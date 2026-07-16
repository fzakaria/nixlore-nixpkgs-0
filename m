From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/nixos-render-docs: add 'nixdoc' collection to nav
Date: Thu, 16 Jul 2026 17:42:37 +0000
Message-ID: <542661.patch.71e8a8d49854@nixpkgs.nixlore.dev>
In-Reply-To: <542661@nixpkgs.nixlore.dev>
References: <542661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542661/commits/71e8a8d49854391f0980bf4b5a74cb71847a7b8d
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the manuals needs a way to place generated pages that have no markdown
file behind them.

This pr adds a new nav entry of the shape: '{ collection, type }'

'type' selects the renderer, so other generated data such as options
can follow later.

Assisted-by: opus-4-8
---
 .../src/nixos_render_docs/manual.py           |  74 ++++++--
 .../src/nixos_render_docs/nixdoc.py           | 179 ++++++++++++++++++
 .../src/tests/test_manual.py                  | 112 +++++++++++
 .../src/tests/test_nixdoc.py                  | 165 ++++++++++++++++
 4 files changed, 519 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/nixdoc.py
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/test_nixdoc.py

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 9b8d419f2920..0f6d3dabf42b 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -11,7 +11,7 @@ from typing import Any, Callable, ClassVar, Generic, NamedTuple, cast, get_args
 
 from markdown_it.token import Token
 
-from . import md, options
+from . import md, nixdoc, options
 from .html import HTMLRenderer, UnresolvedXrefError
 from .manual_structure import (
     FragmentType,
@@ -637,7 +637,16 @@ class ConfigGroup:
     # id-prefix can only be set on a group, matching the legacy "includes" behavior
     id_prefix: str | None = None
 
-ConfigNode = ConfigLeaf | ConfigGroup
+# a collection expands to one page per group found in a generated data file.
+# 'nixdoc' renders a nixdoc manifest-mode export, other types may follow.
+COLLECTION_TYPES = ('nixdoc',)
+
+@dataclass
+class ConfigCollection:
+    collection: str
+    type: str
+
+ConfigNode = ConfigLeaf | ConfigGroup | ConfigCollection
 
 @dataclass
 class ConfigManifest:
@@ -720,12 +729,26 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
         id_prefix = item.get('id-prefix')
         if id_prefix is not None and (not isinstance(id_prefix, str)):
             raise SrcError(src=src, description=f"{where}: 'id-prefix' must be a string when being set")
-        has_file, has_children = 'file' in item, 'children' in item
-        if has_file == has_children:
+        kinds = [k for k in ('file', 'children', 'collection') if k in item]
+        if len(kinds) != 1:
             raise SrcError(
                 src=src,
-                description=f"{where}: must have exactly one of 'file' or 'children'")
-        if has_file:
+                description=f"{where}: must have exactly one of 'file', 'children' or 'collection'")
+        if kinds[0] == 'collection':
+            if not isinstance(item['collection'], str):
+                raise SrcError(src=src, description=f"{where}: 'collection' must be a string")
+            typ = item.get('type')
+            if typ not in COLLECTION_TYPES:
+                raise SrcError(
+                    src=src,
+                    description=f"{where}: 'type' must be one of {list(COLLECTION_TYPES)}, got {typ!r}")
+            # a collection expands to many pages, so a single label or prefix cannot apply
+            if label is not None or id_prefix is not None:
+                raise SrcError(
+                    src=src,
+                    description=f"{where}: a collection accepts neither 'label' nor 'id-prefix'")
+            return ConfigCollection(collection=item['collection'], type=typ)
+        if kinds[0] == 'file':
             if not isinstance(item['file'], str):
                 raise SrcError(src=src, description=f"{where}: 'file' must be a string")
             return ConfigLeaf(file=item['file'], label=label, id_prefix=id_prefix)
@@ -750,13 +773,20 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
         tokens[6:6] = [include]
 
     def _build_config_include(self, nodes: list[ConfigNode], config_file: Path, id_prefix: str | None = None) -> Token:
-        included = [self._build_config_item(node, config_file, id_prefix) for node in nodes]
+        included: list[tuple[list[Token], Path]] = []
+        for node in nodes:
+            included += self._build_config_item(node, config_file, id_prefix)
         token = Token('included_page', '', 0, map=[0, 1])
         token.meta['included'] = included
         token.meta['include-args'] = {}
         return token
 
-    def _build_config_item(self, node: ConfigNode, config_file: Path, id_prefix: str | None = None) -> tuple[list[Token], Path]:
+    # one node may expand to several pages, so this returns a list of fragments
+    def _build_config_item(self, node: ConfigNode, config_file: Path,
+                           id_prefix: str | None = None) -> list[tuple[list[Token], Path]]:
+        if isinstance(node, ConfigCollection):
+            return self._build_config_collection(node, config_file)
+
         if isinstance(node, ConfigLeaf):
             path = (config_file.parent / node.file).resolve()
             leaf_src = path.read_text()
@@ -772,7 +802,7 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
                 self._base_paths.pop()
             if node.label is not None:
                 fragment[1].meta['toc-label'] = node.label
-            return fragment, path
+            return [(fragment, path)]
 
         # TocEntry._collect_entries reads nav-label and nav-id.
         # it builds the sidebar group from them.
@@ -785,7 +815,25 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
         if node.id is not None:
             group.meta['nav-id'] = node.id
 
-        return [group], config_file
+        return [([group], config_file)]
+
+    def _build_config_collection(self, node: ConfigCollection,
+                                 config_file: Path) -> list[tuple[list[Token], Path]]:
+        path = (config_file.parent / node.collection).resolve()
+        try:
+            assert node.type == 'nixdoc', f"unhandled collection type {node.type!r}"
+            sections = nixdoc.render_sections(json.loads(path.read_text()), self._revision)
+        except (OSError, json.JSONDecodeError, nixdoc.NixdocExportError) as e:
+            raise RuntimeError(f"processing {node.type} collection {path}") from e
+        # the export file is the only "location" we can report errors against
+        self._base_paths.append(path)
+        self._current_type.append('page')
+        try:
+            return [(self._parse(src, auto_id_prefix=f"auto-generated-{group_id}"), path)
+                    for group_id, src in sections]
+        finally:
+            self._current_type.pop()
+            self._base_paths.pop()
 
     def _parse(self, src: str, *, auto_id_prefix: None | str = None) -> list[Token]:
         tokens = super()._parse(src,auto_id_prefix=auto_id_prefix)
@@ -975,7 +1023,11 @@ def _build_cli_html(p: argparse.ArgumentParser) -> None:
     p.add_argument('--sidebar-depth', default=2, type=int)
     p.add_argument('--experimental-config', type=Path, help="""
 JSON file of the following form
-{ items: [ { file, label? } | { label, children: [...], id? } ], open: [ id, ... ] }
+{ items: [ { file, label? } | { label, children: [...], id? } | { collection, type } ],
+  open: [ id, ... ] }
+
+A collection reads a generated data file and expands to one page per group in it.
+'type' selects the renderer; only 'nixdoc' exists so far.
 
 Files added through this flag prepend '--infile'
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/nixdoc.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/nixdoc.py
new file mode 100644
index 000000000000..063fb9d40b11
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/nixdoc.py
@@ -0,0 +1,179 @@
+# Render a nixdoc export v1 collection
+#
+# Takes json of v1 export schema
+# https://github.com/nix-community/nixdoc/blob/554a2e2676548f58f85d76b69308447a4e60450d/src/export.rs#L101
+#
+# Returns a commonmark flavour that nixos-render-docs can process
+#
+
+import re
+from typing import Any, NamedTuple
+
+# html anchors only allow certain anchors
+_ANCHOR_HOSTILE = re.compile(r"[^A-Za-z0-9._-]")
+
+def _anchor_id(s: str) -> str:
+    return _ANCHOR_HOSTILE.sub("", s)
+
+_SCHEMA_VERSION = 1
+
+
+class NixdocExportError(Exception):
+    pass
+
+class Source(NamedTuple):
+    file: str
+    line: int
+
+
+class Group(NamedTuple):
+    id: str
+    description: str
+
+
+class Entry(NamedTuple):
+    id: str
+    attr_path: str
+    groups: list[str]
+    description: str
+    source: Source
+
+
+class Export(NamedTuple):
+    groups: list[Group]
+    entries: list[Entry]
+
+
+def _require(obj: dict[str, Any], key: str, ctx: str) -> Any:
+    try:
+        return obj[key]
+    except (KeyError, TypeError) as e:
+        raise NixdocExportError(f"{ctx}: missing required field {key!r}") from e
+
+
+def _parse_group(raw: dict[str, Any]) -> Group:
+    group_id = _require(raw, "id", "group")
+    return Group(id=group_id, description=(raw.get("description") or "").strip())
+
+
+def _parse_entry(raw: dict[str, Any]) -> Entry:
+    entry_id = _require(raw, "id", "entry")
+    ctx = f"entry {entry_id!r}"
+    source = _require(raw, "source", ctx)
+    return Entry(
+        id=entry_id,
+        attr_path=_require(raw, "attrPath", ctx),
+        groups=_require(raw, "groups", ctx),
+        description=_require(raw, "description", ctx),
+        source=Source(file=_require(source, "file", ctx), line=_require(source, "line", ctx)),
+    )
+
+
+def parse_export(data: dict[str, Any]) -> Export:
+    schema = data.get("schemaVersion") if isinstance(data, dict) else None
+    if schema != _SCHEMA_VERSION:
+        raise NixdocExportError(
+            f"unsupported nixdoc export schemaVersion {schema!r}; "
+            f"this renderer supports version {_SCHEMA_VERSION}"
+        )
+    return Export(
+        groups=[_parse_group(g) for g in _require(data, "groups", "export")],
+        entries=[_parse_entry(e) for e in _require(data, "entries", "export")],
+    )
+
+
+def _trim_leading_whitespace(line: str, max_count: int) -> str:
+    count = 0
+    i = 0
+    for ch in line:
+        if ch.isspace() and count < max_count:
+            count += 1
+            i += 1
+        else:
+            break
+    return line[i:]
+
+
+def _get_fence(line: str, allow_info: bool) -> tuple[int, str] | None:
+    if not line:
+        return None
+    first = line[0]
+    if first not in ('`', '~'):
+        return None
+    count = 1
+    for ch in line[1:]:
+        if ch == first:
+            count += 1
+        else:
+            if not allow_info and ch != '\n':
+                return None
+            return (count, first)
+    return (count, first)
+
+
+def _handle_heading(line: str, levels: int) -> str:
+    hashes = 0
+    for ch in line:
+        if ch == '#':
+            hashes += 1
+        else:
+            break
+    rest = line[hashes:]
+    new_hashes = min(hashes + levels, 6)
+    return f"{'#' * new_hashes}{rest}"
+
+
+def shift_headings(text: str, levels: int) -> str:
+    result: list[str] = []
+    curr_fence: tuple[int, str] | None = None
+    for raw_line in text.splitlines(keepends=True):
+        line = _trim_leading_whitespace(raw_line, 3)
+        if line.startswith("```") or line.startswith("~~~"):
+            if curr_fence is None:
+                curr_fence = _get_fence(line, True)
+            else:
+                end = _get_fence(line, False)
+                if end is not None:
+                    start_count, start_char = curr_fence
+                    end_count, end_char = end
+                    if start_char == end_char and start_count <= end_count:
+                        curr_fence = None
+
+        if curr_fence is None and line.startswith('#'):
+            result.append(_handle_heading(line, levels))
+        else:
+            result.append(raw_line)
+    return "".join(result)
+
+
+def _located_at(source: Source, revision: str) -> str:
+    url = f"https://github.com/NixOS/nixpkgs/blob/{revision}/{source.file}#L{source.line}"
+    return f"Located at [{source.file}:{source.line}]({url}) in `<nixpkgs>`."
+
+
+def render_group(group: Group, entries: list[Entry], revision: str) -> str:
+    parts = [f"# {group.id} {{#sec-functions-library-{_anchor_id(group.id)}}}\n"]
+    if group.description:
+        parts.append(shift_headings(group.description, 1) + "\n")
+
+    for entry in entries:
+        parts.append(f"## `{entry.attr_path}` {{#function-library-{_anchor_id(entry.id)}}}\n")
+        body = shift_headings(entry.description.strip(), 2)
+        if body:
+            parts.append(body + "\n")
+        parts.append(_located_at(entry.source, revision) + "\n")
+
+    return "\n".join(parts)
+
+
+def render_sections(data: dict[str, Any], revision: str) -> list[tuple[str, str]]:
+    export = parse_export(data)
+    by_group: dict[str, list[Entry]] = {group.id: [] for group in export.groups}
+    for entry in export.entries:
+        for group_id in entry.groups:
+            if group_id in by_group:
+                by_group[group_id].append(entry)
+    return [
+        (group.id, render_group(group, by_group[group.id], revision))
+        for group in export.groups
+    ]
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
index bc004fc13a4e..11cea023eb72 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
@@ -518,3 +518,115 @@ def test_config_id_prefix_fails(tmp_path: Path) -> None:
             {"asserts.md": _NIXDOC_SNIPPET1},
         )
     assert "heading does not have an id" in str(excinfo.value.__cause__)
+
+
+_NIXDOC_EXPORT = {
+    "schemaVersion": 1,
+    "groups": [
+        {"id": "asserts", "description": "assertion functions"},
+        {"id": "attrsets", "description": "attribute set functions"},
+    ],
+    "entries": [
+        {
+            "id": "lib.asserts.assertMsg",
+            "attrPath": "lib.asserts.assertMsg",
+            "description": "Throw if pred is false.\n\n# Inputs\n\n`pred`\n",
+            "groups": ["asserts"],
+            "source": {"file": "lib/asserts.nix", "line": 21},
+        },
+        {
+            "id": "lib.attrsets.mapAttrs-prime",
+            "attrPath": "lib.attrsets.mapAttrs'",
+            "description": "Maps over attrs.",
+            "groups": ["attrsets"],
+            "source": {"file": "lib/attrsets.nix", "line": 42},
+        },
+    ],
+}
+
+
+def _render_with_collection(tmp_path: Path, export: object, **kwargs: object) -> str:
+    return _render_with_config(
+        tmp_path,
+        {"items": [{"collection": "lib-functions.json", "type": "nixdoc"}]},
+        {"lib-functions.json": json.dumps(export)},
+        **kwargs,  # type: ignore[arg-type]
+    )
+
+
+def test_config_collection_renders_one_page_per_group(tmp_path: Path) -> None:
+    html = _render_with_collection(tmp_path, _NIXDOC_EXPORT)
+    # groups become pages, so their headings sit at the level of a config leaf
+    assert '<h2 id="sec-functions-library-asserts" class="title"' in html
+    assert '<h2 id="sec-functions-library-attrsets" class="title"' in html
+    assert "assertion functions" in html
+    # entries nest below their group
+    assert '<h3 id="function-library-lib.asserts.assertMsg" class="title"' in html
+    assert '<h3 id="function-library-lib.attrsets.mapAttrs-prime" class="title"' in html
+    assert "lib.attrsets.mapAttrs&#x27;" in html
+
+
+def test_config_collection_keeps_group_order(tmp_path: Path) -> None:
+    html = _render_with_collection(tmp_path, _NIXDOC_EXPORT)
+    ids = [id for id in _heading_ids(html) if id.startswith("sec-functions-library-")]
+    assert ids == ["sec-functions-library-asserts", "sec-functions-library-attrsets"]
+
+
+def test_config_collection_pages_are_sidebar_siblings(tmp_path: Path) -> None:
+    html = _render_with_collection(tmp_path, _NIXDOC_EXPORT)
+    assert 'href="#sec-functions-library-asserts"' in html
+    assert 'href="#sec-functions-library-attrsets"' in html
+
+
+def test_config_collection_prefixes_generated_ids_per_group(tmp_path: Path) -> None:
+    html = _render_with_collection(tmp_path, _NIXDOC_EXPORT)
+    # '# Inputs' in the doc comment has no authored anchor, so it gets one
+    generated = [id for id in _heading_ids(html) if id.startswith("auto-generated-")]
+    assert generated and all(id.startswith("auto-generated-asserts-") for id in generated)
+
+
+def test_config_collection_links_source_to_revision(tmp_path: Path) -> None:
+    html = _render_with_collection(tmp_path, _NIXDOC_EXPORT)
+    assert 'href="https://github.com/NixOS/nixpkgs/blob/1.0.0/lib/asserts.nix#L21"' in html
+
+
+def test_config_collection_renders_before_manual(tmp_path: Path) -> None:
+    html = _render_with_collection(tmp_path, _NIXDOC_EXPORT)
+    assert html.index("assertion functions") < html.index("Manual body.")
+
+
+def test_config_collection_rejects_unknown_type(tmp_path: Path) -> None:
+    with pytest.raises(RuntimeError) as excinfo:
+        _render_with_config(
+            tmp_path,
+            {"items": [{"collection": "lib-functions.json", "type": "options"}]},
+            {"lib-functions.json": json.dumps(_NIXDOC_EXPORT)},
+        )
+    assert "'type' must be one of ['nixdoc']" in str(excinfo.value.__cause__)
+
+
+def test_config_collection_rejects_label_and_id_prefix(tmp_path: Path) -> None:
+    for extra in ({"label": "Library"}, {"id-prefix": "auto-generated"}):
+        with pytest.raises(RuntimeError) as excinfo:
+            _render_with_config(
+                tmp_path,
+                {"items": [{"collection": "lib-functions.json", "type": "nixdoc"} | extra]},
+                {"lib-functions.json": json.dumps(_NIXDOC_EXPORT)},
+            )
+        assert "neither 'label' nor 'id-prefix'" in str(excinfo.value.__cause__)
+
+
+def test_config_collection_excludes_file_and_children(tmp_path: Path) -> None:
+    with pytest.raises(RuntimeError) as excinfo:
+        _render_with_config(
+            tmp_path,
+            {"items": [{"collection": "lib-functions.json", "type": "nixdoc", "file": "x.md"}]},
+            {"x.md": "# X {#x}\n\nB.\n"},
+        )
+    assert "exactly one of 'file', 'children' or 'collection'" in str(excinfo.value.__cause__)
+
+
+def test_config_collection_rejects_unsupported_export(tmp_path: Path) -> None:
+    with pytest.raises(RuntimeError) as excinfo:
+        _render_with_collection(tmp_path, _NIXDOC_EXPORT | {"schemaVersion": 2})
+    assert "nixdoc collection" in str(excinfo.value.__cause__)
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_nixdoc.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_nixdoc.py
new file mode 100644
index 000000000000..a4f2f3fd7446
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_nixdoc.py
@@ -0,0 +1,165 @@
+import pytest
+
+from nixos_render_docs import nixdoc
+
+
+def test_shift_headings_basic() -> None:
+    assert nixdoc.shift_headings("# H1", 2) == "### H1"
+    assert nixdoc.shift_headings("## H2", 2) == "#### H2"
+
+
+def test_shift_headings_caps_at_h6() -> None:
+    assert nixdoc.shift_headings("###### H6", 2) == "###### H6"
+    assert nixdoc.shift_headings("##### H5", 2) == "###### H5"
+
+
+def test_shift_headings_preserves_multiline_and_endings() -> None:
+    src = "# One\n\nbody\n\n## Two\n"
+    assert nixdoc.shift_headings(src, 2) == "### One\n\nbody\n\n#### Two\n"
+
+
+def test_shift_headings_ignores_fenced_nix_comments() -> None:
+    src = "# Real heading\n\n```nix\n# not a heading\nfoo = 1;\n```\n"
+    out = nixdoc.shift_headings(src, 2)
+    assert out == "### Real heading\n\n```nix\n# not a heading\nfoo = 1;\n```\n"
+
+
+def test_shift_headings_tilde_fence() -> None:
+    src = "~~~\n# fenced\n~~~\n# heading\n"
+    out = nixdoc.shift_headings(src, 2)
+    assert out == "~~~\n# fenced\n~~~\n### heading\n"
+
+
+def test_shift_headings_indented_heading_shifted() -> None:
+    # up to 3 leading spaces is still a heading
+    assert nixdoc.shift_headings("   # H1", 2) == "### H1"
+
+
+def test_shift_headings_four_space_indent_not_a_heading() -> None:
+    # 4+ spaces is an indented code block, not a heading
+    assert nixdoc.shift_headings("    # code", 2) == "    # code"
+
+
+_REVISION = "abc123revision"
+
+
+def _export() -> dict[str, object]:
+    return {
+        "schemaVersion": 1,
+        "groups": [
+            {"id": "strings", "description": "string manipulation functions"},
+            {
+                "id": "fileset",
+                "description": (
+                    "[]{#sec-anchor-compat}\n\n"
+                    "Intro prose for the file set library.\n\n"
+                    "# Overview {#sec-fileset-overview}\n\n"
+                    "Some overview text.\n"
+                ),
+            },
+        ],
+        "entries": [
+            {
+                "id": "lib.attrsets.mapAttrs-prime",
+                "attrPath": "lib.attrsets.mapAttrs'",
+                "description": "Maps over attrs.\n\n# Example\n\n```nix\n# a comment\nmapAttrs' f s\n```\n",
+                "groups": ["strings"],
+                "source": {"file": "lib/attrsets.nix", "line": 42, "column": 3},
+            },
+            {
+                "id": "lib.strings.optionalString",
+                "attrPath": "lib.strings.optionalString",
+                "description": "Return a string if a condition holds.",
+                "groups": ["strings"],
+                "source": {"file": "lib/strings.nix", "line": 238, "column": 3},
+            },
+            {
+                "id": "lib.fileset.toSource",
+                "attrPath": "lib.fileset.toSource",
+                "description": "Add files to the store.",
+                "groups": ["fileset"],
+                "source": {"file": "lib/fileset/default.nix", "line": 10, "column": 3},
+            },
+        ],
+    }
+
+
+def _sections() -> dict[str, str]:
+    return dict(nixdoc.render_sections(_export(), _REVISION))
+
+
+def test_one_section_per_group_in_declared_order() -> None:
+    sections = nixdoc.render_sections(_export(), _REVISION)
+    assert [group_id for group_id, _src in sections] == ["strings", "fileset"]
+
+
+def test_group_heading_carries_anchor() -> None:
+    assert _sections()["strings"].startswith(
+        "# strings {#sec-functions-library-strings}\n")
+
+
+def test_group_description_headings_are_shifted() -> None:
+    fileset = _sections()["fileset"]
+    # authored anchors survive, the authored '# Overview' becomes a subheading
+    assert "[]{#sec-anchor-compat}" in fileset
+    assert "## Overview {#sec-fileset-overview}" in fileset
+
+
+def test_entry_heading_carries_attr_path_and_anchor() -> None:
+    assert (
+        "## `lib.strings.optionalString` {#function-library-lib.strings.optionalString}"
+        in _sections()["strings"]
+    )
+
+
+def test_entry_anchor_drops_characters_an_anchor_cannot_hold() -> None:
+    # lib.trivial."or" is a real attribute. an unescaped quote would break the anchor
+    # syntax and leak the literal '{#...}' into the heading text.
+    export = _export()
+    export["entries"] = [{
+        "id": 'lib.trivial."or"',
+        "attrPath": 'lib.trivial."or"',
+        "description": "Boolean or.",
+        "groups": ["strings"],
+        "source": {"file": "lib/trivial.nix", "line": 212},
+    }]
+    section = dict(nixdoc.render_sections(export, _REVISION))["strings"]
+    assert '## `lib.trivial."or"` {#function-library-lib.trivial.or}' in section
+
+
+def test_entry_description_headings_are_shifted_below_entry() -> None:
+    # the entry heading is h2, so an authored '# Example' must land on h3
+    assert "### Example" in _sections()["strings"]
+
+
+def test_fenced_nix_comment_is_not_shifted() -> None:
+    assert "```nix\n# a comment\nmapAttrs' f s\n```" in _sections()["strings"]
+
+
+def test_entries_are_grouped_by_declared_group() -> None:
+    sections = _sections()
+    assert "lib.fileset.toSource" in sections["fileset"]
+    assert "lib.fileset.toSource" not in sections["strings"]
+
+
+def test_located_at_links_to_the_revision() -> None:
+    assert (
+        "Located at [lib/strings.nix:238]"
+        f"(https://github.com/NixOS/nixpkgs/blob/{_REVISION}/lib/strings.nix#L238)"
+        " in `<nixpkgs>`."
+    ) in _sections()["strings"]
+
+
+def test_unsupported_schema_version_raises() -> None:
+    export = _export() | {"schemaVersion": 2}
+    with pytest.raises(nixdoc.NixdocExportError) as excinfo:
+        nixdoc.render_sections(export, _REVISION)
+    assert "schemaVersion 2" in str(excinfo.value)
+
+
+def test_missing_required_field_raises() -> None:
+    export = _export()
+    del export["entries"][0]["attrPath"]  # type: ignore[index]
+    with pytest.raises(nixdoc.NixdocExportError) as excinfo:
+        nixdoc.render_sections(export, _REVISION)
+    assert "missing required field 'attrPath'" in str(excinfo.value)
