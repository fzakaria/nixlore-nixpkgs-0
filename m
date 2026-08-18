From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lark-cli: extract API registry from official release binary
Date: Tue, 18 Aug 2026 18:04:36 +0000
Message-ID: <554000.patch.0079a49e41b6@nixpkgs.nixlore.dev>
In-Reply-To: <554000@nixpkgs.nixlore.dev>
References: <554000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554000/commits/0079a49e41b66e7313d9d4885e49e2a8a724211b
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the metaData fetch from the live api_definition endpoint with extraction from the official release binary for the same version.

Why: the endpoint behind scripts/fetch_meta.py (open.feishu.cn/api/tools/open/api_definition?protocol=meta) serves a continuously updated document and offers no way to pin a version:

- the data_version parameter is only an exact-match conditional against a constant "1.0.0" that is never bumped (content changed at least five times since June while the field stayed 1.0.0);
- client_version is ignored (v1.0.58 and v1.0.88 URLs return byte-identical data);
- there is no ETag, Last-Modified, or historical access.

Hash-pinning such a URL therefore breaks as soon as the content drifts, and past revisions of this package become unbuildable because the bytes behind the URL are gone forever; this already happened to 1.0.58, whose pinned hash can no longer be fetched from the endpoint or the binary cache.

Upstream instead embeds the exact registry each release was built with into the release binary itself (build.sh runs fetch_meta.py before go build; internal/registry/loader_embedded.go go:embeds the file). Release artifacts are immutable per version and checksummed upstream (checksums.txt, npm dist.integrity), so extracting the registry from the binary for the exact packaged version is byte-exact, version-faithful (building 1.0.x yields the registry the official 1.0.x binary ships with), and reproducible for old revisions.

extract-meta.py locates the embedded document without depending on its key order, which is whatever the endpoint used when upstream built the release (1.0.58 and 1.0.88 already differ). Since json.dump(..., indent=2) indents nested objects deeper, a newline followed by exactly two spaces can only occur at the top level of a pretty-printed document; every such '{' is a candidate, and the only one that parses as JSON with a non-empty "services" list is the registry. Extraction never executes the binary, so the linux-amd64 tarball works as the source on every platform. Verified byte-identical to the registry embedded in the official 1.0.88 and 1.0.58 binaries (both known key layouts) and against a synthetic binary with a shuffled key order.

This removes the drift problem at the root and supersedes the need to detect stale metaData hashes via the derivation name; metaDataRelease keeps the version in its fixed-output derivation name so a version bump always forces a fresh, verified download.
---
 pkgs/by-name/la/lark-cli/extract-meta.py | 108 +++++++++++++++++++++++
 pkgs/by-name/la/lark-cli/package.nix     |  49 +++++++---
 2 files changed, 146 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/la/lark-cli/extract-meta.py

diff --git a/pkgs/by-name/la/lark-cli/extract-meta.py b/pkgs/by-name/la/lark-cli/extract-meta.py
new file mode 100644
index 000000000000..b4c40628299a
--- /dev/null
+++ b/pkgs/by-name/la/lark-cli/extract-meta.py
@@ -0,0 +1,108 @@
+#!/usr/bin/env python3
+"""Extract the API registry embedded in an official lark-cli release binary.
+
+lark-cli embeds its registry of Lark Open Platform APIs
+(internal/registry/meta_data.json) into the binary at build time:
+build.sh runs scripts/fetch_meta.py and internal/registry/loader_embedded.go
+pulls the file in via go:embed. scripts/fetch_meta.py stores the document
+with json.dump(..., indent=2), so the registry exists verbatim in the
+binary's read-only data section as a pretty-printed JSON object.
+
+This script locates that object without anchoring on any particular key
+order: the key order of the embedded registry is whatever the API endpoint
+used on the day upstream built the release (releases 1.0.58 and 1.0.88
+already differ), so it enumerates every pretty-printed top-level object in
+the binary and keeps the only one that parses as JSON with a non-empty
+"services" list. Extraction uses a brace-matching scan that is string- and
+escape-aware. The binary is never executed, so the linux-amd64 release
+artifact works as the source on every platform.
+
+If upstream changes how the registry is embedded, extraction fails loudly
+instead of silently producing stale data.
+"""
+
+import json
+import sys
+
+
+def candidates(data: bytes):
+    # json.dump(..., indent=2) indents nested objects deeper, so a newline
+    # followed by exactly two spaces can only occur at the top level of a
+    # pretty-printed document: every such '{' is a candidate, and inner
+    # objects of the registry itself never match. Raw newlines cannot occur
+    # inside JSON strings, so string literals produce no false candidates
+    # either. The registry's own key order is whatever the endpoint used
+    # when upstream built the release; do not anchor on any specific key.
+    marker = b'{\n  "'
+    start = 0
+    while True:
+        offset = data.find(marker, start)
+        if offset < 0:
+            return
+        start = offset + 1
+        yield offset
+
+
+def extract_object(data: bytes, start: int) -> bytes | None:
+    # Returns the bytes of the JSON object starting at `start`, or None when
+    # the bytes do not form one. Bails out on NUL bytes and unbalanced
+    # closes, which end non-JSON regions of the binary quickly.
+    depth = 0
+    in_string = False
+    escaped = False
+    for offset in range(start, len(data)):
+        byte = data[offset]
+        if byte == 0:
+            return None
+        if in_string:
+            if escaped:
+                escaped = False
+            elif byte == 0x5C:  # backslash
+                escaped = True
+            elif byte == 0x22:  # double quote
+                in_string = False
+        elif byte == 0x22:
+            in_string = True
+        elif byte == 0x7B:  # '{'
+            depth += 1
+        elif byte == 0x7D:  # '}'
+            depth -= 1
+            if depth < 0:
+                return None
+            if depth == 0:
+                return data[start : offset + 1]
+    return None
+
+
+def main() -> None:
+    if len(sys.argv) != 3:
+        sys.exit(f"usage: {sys.argv[0]} LARK_CLI_BINARY OUTPUT_JSON")
+
+    binary_path, output_path = sys.argv[1], sys.argv[2]
+    with open(binary_path, "rb") as fp:
+        data = fp.read()
+
+    registry = None
+    for start in candidates(data):
+        blob = extract_object(data, start)
+        if blob is None:
+            continue
+        try:
+            document = json.loads(blob)
+        except ValueError:
+            continue
+        # The real registry is the only candidate with a non-empty service
+        # list; embedded fallbacks look like {"version":"0.0.0","services":[]}.
+        if isinstance(document.get("services"), list) and document["services"]:
+            if registry is None or len(blob) > len(registry):
+                registry = blob
+
+    if registry is None:
+        sys.exit("no embedded API registry found in binary")
+
+    with open(output_path, "wb") as fp:
+        fp.write(registry)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index 109899b80d1f..542ba35e969c 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -3,7 +3,8 @@
   buildGoModule,
   fetchFromGitHub,
   fetchurl,
-  jq,
+  python3,
+  runCommand,
   testers,
   nix-update-script,
 }:
@@ -25,17 +26,43 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
-  metaData = fetchurl {
-    pname = "meta_data.json";
-    inherit (finalAttrs) version;
-    url = "https://open.feishu.cn/api/tools/open/api_definition?protocol=meta&client_version=v${finalAttrs.version}";
-    hash = "sha256-JEt2n3mcTNMuZf81c9VyoruABrgXVz5u6SxHg+lTWDI=";
-    postFetch = ''
-      ${lib.getExe jq} -S ".data" "$out" > normalized
-      mv normalized "$out"
-    '';
+  # The registry of Open Platform APIs that lark-cli embeds at build time
+  # (internal/registry/meta_data.json). Upstream regenerates this file on
+  # every build from a live endpoint (scripts/fetch_meta.py,
+  # https://open.feishu.cn/api/tools/open/api_definition?protocol=meta).
+  # That endpoint serves a continuously updated document with no way to pin
+  # a version: the "data_version" parameter is only an exact-match
+  # conditional against a constant "1.0.0" that is never bumped,
+  # "client_version" is ignored, and there is no ETag, Last-Modified or
+  # historical access. Hash-pinning such a URL breaks as soon as the content
+  # drifts, and old revisions of this package become unbuildable because the
+  # bytes behind the URL are gone forever; this already happened to 1.0.58.
+  #
+  # The official release binaries embed the exact registry that upstream
+  # built the corresponding version with (build.sh runs fetch_meta.py before
+  # go build, and loader_embedded.go go:embeds the file). Release artifacts
+  # are immutable per version and checksummed upstream, so we extract the
+  # registry from the binary for this exact version instead: byte-exact,
+  # version-faithful (building 1.0.x yields the registry the official 1.0.x
+  # binary ships with) and reproducible for old revisions. Extraction is a
+  # pure byte scan, so the linux-amd64 tarball works on every platform.
+  # Hash recorded in the release checksums.txt.
+  metaDataRelease = fetchurl {
+    name = "lark-cli-${finalAttrs.version}-linux-amd64.tar.gz";
+    url = "https://github.com/larksuite/cli/releases/download/v${finalAttrs.version}/lark-cli-${finalAttrs.version}-linux-amd64.tar.gz";
+    hash = "sha256-SX3iCTms3SquTImP6noMpx1aRZ7VQyAudiqLyzIo7/4=";
   };
 
+  metaData =
+    runCommand "meta_data.json-${finalAttrs.version}"
+      {
+        nativeBuildInputs = [ python3 ];
+      }
+      ''
+        tar xf ${finalAttrs.metaDataRelease} lark-cli
+        python3 ${./extract-meta.py} lark-cli $out
+      '';
+
   postPatch = ''
     cp ${finalAttrs.metaData} internal/registry/meta_data.json
   '';
@@ -56,7 +83,7 @@ buildGoModule (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--custom-dep"
-        "metaData"
+        "metaDataRelease"
       ];
     };
   };
