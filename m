From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-go-grpc: 1.6.0 -> 1.6.1
Date: Fri, 06 Mar 2026 03:13:01 +0000
Message-ID: <497065.patch.3694e35bfb9f@nixpkgs.nixlore.dev>
In-Reply-To: <497065@nixpkgs.nixlore.dev>
References: <497065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497065/commits/3694e35bfb9fb45db55bd79e226917fc26c2eb7d
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pr/protoc-gen-go-grpc/package.nix |  7 +-
 pkgs/by-name/pr/protoc-gen-go-grpc/update.py  | 68 +++++++++++++++++++
 2 files changed, 72 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/pr/protoc-gen-go-grpc/update.py

diff --git a/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix b/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix
index 95069389899e..aea9547dce27 100644
--- a/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "protoc-gen-go-grpc";
-  version = "1.6.0";
+  version = "1.6.1";
   modRoot = "cmd/protoc-gen-go-grpc";
 
   src = fetchFromGitHub {
     owner = "grpc";
     repo = "grpc-go";
     rev = "cmd/protoc-gen-go-grpc/v${finalAttrs.version}";
-    hash = "sha256-Ay8X7NoS81ubMtFMrvQINhGAFV/Yh75AXh7/Y9lCJDo=";
+    hash = "sha256-s6GZ9K0Wy18YF1RBL0RGDCbtCfAV2bskq6DNXwyorgg=";
   };
 
-  vendorHash = "sha256-s26T7pht7YU1LJIM3edtuPb+KVezqG3m+8CxM+l1ty4=";
+  vendorHash = "sha256-+D3prb03c/Vgm+p3CxCZw14UMCvrDc1Cllzn1znZAE0=";
 
   ldflags = [
     "-s"
@@ -27,6 +27,7 @@ buildGoModule (finalAttrs: {
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
   };
+  passthru.updateScript = ./update.py;
 
   meta = {
     description = "Go language implementation of gRPC. HTTP/2 based RPC";
diff --git a/pkgs/by-name/pr/protoc-gen-go-grpc/update.py b/pkgs/by-name/pr/protoc-gen-go-grpc/update.py
new file mode 100755
index 000000000000..399ef859f12a
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-go-grpc/update.py
@@ -0,0 +1,68 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i python -p "python3.withPackages (ps: with ps; [ ps.httpx ])" nix-update
+
+import os
+import re
+import subprocess
+
+import httpx
+
+
+URL = "https://api.github.com/repos/grpc/grpc-go/git/matching-refs/tags/cmd/protoc-gen-go-grpc/v"
+TAG_RE = re.compile(r"^refs/tags/(cmd/protoc-gen-go-grpc/v(\d+)\.(\d+)\.(\d+))$")
+
+
+def get_latest_tag() -> str:
+    headers = {
+        "Accept": "application/vnd.github+json",
+    }
+    token = os.getenv("GITHUB_TOKEN")
+    if token:
+        headers["Authorization"] = f"Bearer {token}"
+
+    with httpx.Client(timeout=30.0, follow_redirects=True) as client:
+        response = client.get(URL, headers=headers)
+        response.raise_for_status()
+        refs = response.json()
+
+    if not isinstance(refs, list):
+        raise RuntimeError("Unexpected response from GitHub API")
+
+    best_tag = None
+    best_version = None
+    for ref in refs:
+        if not isinstance(ref, dict):
+            continue
+        ref_name = ref.get("ref", "")
+        match = TAG_RE.fullmatch(ref_name)
+        if match is None:
+            continue
+        version = tuple(int(part) for part in match.groups()[1:])
+        if best_version is None or version > best_version:
+            best_version = version
+            best_tag = match.group(1)
+
+    if best_tag is None:
+        raise RuntimeError("No matching protoc-gen-go-grpc tags found")
+
+    return best_tag
+
+
+def main() -> int:
+    latest_tag = get_latest_tag()
+    version = latest_tag.removeprefix("cmd/protoc-gen-go-grpc/v")
+
+    subprocess.run(
+        [
+            "nix-update",
+            "protoc-gen-go-grpc",
+            "--version",
+            version,
+        ],
+        check=True,
+    )
+    return 0
+
+
+if __name__ == "__main__":
+    raise SystemExit(main())
