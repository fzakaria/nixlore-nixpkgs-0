From: "zehuajun" <zehuajun@zehuajun.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lark-cli: 1.0.98 -> 1.0.99
Date: Fri, 06 Nov 2026 08:52:25 +0000
Message-ID: <583930.patch.3977eed9f750@nixpkgs.nixlore.dev>
In-Reply-To: <583930@nixpkgs.nixlore.dev>
References: <583930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583930/commits/3977eed9f750e6e39b07b65278c0acd3c69cf89e
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream no longer fetches the Open Platform API registry at build time
(larksuite/cli#2232, first shipped in v1.0.99): scripts/fetch_meta.py and
internal/registry/meta_data.json are gone, and the registry is now a
catalog snapshot committed to the repository
(internal/registry/catalog/*.json, embedded by internal/registry/snapshot.go).

Remove the workaround that extracted the registry from the official release
binary and patched it into the source tree, together with its
extract-meta.py helper, and turn updateScript back into a plain nix-update
invocation. vendorHash is unchanged, as go.mod and go.sum are identical
between 1.0.98 and 1.0.99.

Assisted-by: DeepSeek-V4.1-Flash
---
 pkgs/by-name/la/lark-cli/extract-meta.py | 108 -----------------------
 pkgs/by-name/la/lark-cli/package.nix     |  71 +--------------
 2 files changed, 4 insertions(+), 175 deletions(-)
 delete mode 100644 pkgs/by-name/la/lark-cli/extract-meta.py

diff --git a/pkgs/by-name/la/lark-cli/extract-meta.py b/pkgs/by-name/la/lark-cli/extract-meta.py
deleted file mode 100644
index b4c40628299a..000000000000
--- a/pkgs/by-name/la/lark-cli/extract-meta.py
+++ /dev/null
@@ -1,108 +0,0 @@
-#!/usr/bin/env python3
-"""Extract the API registry embedded in an official lark-cli release binary.
-
-lark-cli embeds its registry of Lark Open Platform APIs
-(internal/registry/meta_data.json) into the binary at build time:
-build.sh runs scripts/fetch_meta.py and internal/registry/loader_embedded.go
-pulls the file in via go:embed. scripts/fetch_meta.py stores the document
-with json.dump(..., indent=2), so the registry exists verbatim in the
-binary's read-only data section as a pretty-printed JSON object.
-
-This script locates that object without anchoring on any particular key
-order: the key order of the embedded registry is whatever the API endpoint
-used on the day upstream built the release (releases 1.0.58 and 1.0.88
-already differ), so it enumerates every pretty-printed top-level object in
-the binary and keeps the only one that parses as JSON with a non-empty
-"services" list. Extraction uses a brace-matching scan that is string- and
-escape-aware. The binary is never executed, so the linux-amd64 release
-artifact works as the source on every platform.
-
-If upstream changes how the registry is embedded, extraction fails loudly
-instead of silently producing stale data.
-"""
-
-import json
-import sys
-
-
-def candidates(data: bytes):
-    # json.dump(..., indent=2) indents nested objects deeper, so a newline
-    # followed by exactly two spaces can only occur at the top level of a
-    # pretty-printed document: every such '{' is a candidate, and inner
-    # objects of the registry itself never match. Raw newlines cannot occur
-    # inside JSON strings, so string literals produce no false candidates
-    # either. The registry's own key order is whatever the endpoint used
-    # when upstream built the release; do not anchor on any specific key.
-    marker = b'{\n  "'
-    start = 0
-    while True:
-        offset = data.find(marker, start)
-        if offset < 0:
-            return
-        start = offset + 1
-        yield offset
-
-
-def extract_object(data: bytes, start: int) -> bytes | None:
-    # Returns the bytes of the JSON object starting at `start`, or None when
-    # the bytes do not form one. Bails out on NUL bytes and unbalanced
-    # closes, which end non-JSON regions of the binary quickly.
-    depth = 0
-    in_string = False
-    escaped = False
-    for offset in range(start, len(data)):
-        byte = data[offset]
-        if byte == 0:
-            return None
-        if in_string:
-            if escaped:
-                escaped = False
-            elif byte == 0x5C:  # backslash
-                escaped = True
-            elif byte == 0x22:  # double quote
-                in_string = False
-        elif byte == 0x22:
-            in_string = True
-        elif byte == 0x7B:  # '{'
-            depth += 1
-        elif byte == 0x7D:  # '}'
-            depth -= 1
-            if depth < 0:
-                return None
-            if depth == 0:
-                return data[start : offset + 1]
-    return None
-
-
-def main() -> None:
-    if len(sys.argv) != 3:
-        sys.exit(f"usage: {sys.argv[0]} LARK_CLI_BINARY OUTPUT_JSON")
-
-    binary_path, output_path = sys.argv[1], sys.argv[2]
-    with open(binary_path, "rb") as fp:
-        data = fp.read()
-
-    registry = None
-    for start in candidates(data):
-        blob = extract_object(data, start)
-        if blob is None:
-            continue
-        try:
-            document = json.loads(blob)
-        except ValueError:
-            continue
-        # The real registry is the only candidate with a non-empty service
-        # list; embedded fallbacks look like {"version":"0.0.0","services":[]}.
-        if isinstance(document.get("services"), list) and document["services"]:
-            if registry is None or len(blob) > len(registry):
-                registry = blob
-
-    if registry is None:
-        sys.exit("no embedded API registry found in binary")
-
-    with open(output_path, "wb") as fp:
-        fp.write(registry)
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index 49281fddf058..23009e0dd3aa 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -2,18 +2,13 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchurl,
-  python3,
-  runCommand,
+  nix-update-script,
   testers,
-  writeShellApplication,
-  common-updater-scripts,
-  nix-update,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "lark-cli";
-  version = "1.0.98";
+  version = "1.0.99";
 
   __structuredAttrs = true;
 
@@ -21,54 +16,13 @@ buildGoModule (finalAttrs: {
     owner = "larksuite";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EjahQyEig/3ATH/DqbSsATq5wylYUxYdOHV2GsNdMcI=";
+    hash = "sha256-9QRpUgsoUSCArlXMh8dRaVIeqV+HtTgoUuxI9uZvhRY=";
   };
 
   vendorHash = "sha256-5ecTHuvSeSUVVC3hI/nzZsRFjl7ppgTY3NHuHB4pojA=";
 
   subPackages = [ "." ];
 
-  # The registry of Open Platform APIs that lark-cli embeds at build time
-  # (internal/registry/meta_data.json). Upstream regenerates this file on
-  # every build from a live endpoint (scripts/fetch_meta.py,
-  # https://open.feishu.cn/api/tools/open/api_definition?protocol=meta).
-  # That endpoint serves a continuously updated document with no way to pin
-  # a version: the "data_version" parameter is only an exact-match
-  # conditional against a constant "1.0.0" that is never bumped,
-  # "client_version" is ignored, and there is no ETag, Last-Modified or
-  # historical access. Hash-pinning such a URL breaks as soon as the content
-  # drifts, and old revisions of this package become unbuildable because the
-  # bytes behind the URL are gone forever; this already happened to 1.0.58.
-  #
-  # The official release binaries embed the exact registry that upstream
-  # built the corresponding version with (build.sh runs fetch_meta.py before
-  # go build, and loader_embedded.go go:embeds the file). Release artifacts
-  # are immutable per version and checksummed upstream, so we extract the
-  # registry from the binary for this exact version instead: byte-exact,
-  # version-faithful (building 1.0.x yields the registry the official 1.0.x
-  # binary ships with) and reproducible for old revisions. Extraction is a
-  # pure byte scan, so the linux-amd64 tarball works on every platform.
-  # Hash recorded in the release checksums.txt.
-  metaDataRelease = fetchurl {
-    name = "lark-cli-${finalAttrs.version}-linux-amd64.tar.gz";
-    url = "https://github.com/larksuite/cli/releases/download/v${finalAttrs.version}/lark-cli-${finalAttrs.version}-linux-amd64.tar.gz";
-    hash = "sha256-ShLct6CqslmG2LzQRstFsIJ4UxqarDoStTzz2Uc4/oA=";
-  };
-
-  metaData =
-    runCommand "meta_data.json-${finalAttrs.version}"
-      {
-        nativeBuildInputs = [ python3 ];
-      }
-      ''
-        tar xf ${finalAttrs.metaDataRelease} lark-cli
-        python3 ${./extract-meta.py} lark-cli $out
-      '';
-
-  postPatch = ''
-    cp ${finalAttrs.metaData} internal/registry/meta_data.json
-  '';
-
   postInstall = ''
     mv $out/bin/cli $out/bin/lark-cli
   '';
@@ -80,24 +34,7 @@ buildGoModule (finalAttrs: {
     "-X github.com/larksuite/cli/internal/build.Date=2026-06-01"
   ];
 
-  passthru = {
-    inherit (finalAttrs) metaData;
-    updateScript = lib.getExe (writeShellApplication {
-      name = "update-lark-cli";
-      runtimeInputs = [
-        common-updater-scripts
-        nix-update
-      ];
-      text = ''
-        nix-update --src-only lark-cli "$@"
-        # goModules runs postPatch, so update the registry archive before
-        # computing vendorHash. nix-update processes custom deps too late.
-        update-source-version lark-cli --source-key=metaDataRelease \
-          --ignore-same-version --ignore-same-hash
-        nix-update --version=skip lark-cli
-      '';
-    });
-  };
+  passthru.updateScript = nix-update-script { };
 
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
