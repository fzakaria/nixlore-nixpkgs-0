From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] protoc-gen-connect-go: 1.21.0 -> 2.0.0
Date: Fri, 09 Oct 2026 08:58:52 +0000
Message-ID: <572060.patch.47590b607ea6@nixpkgs.nixlore.dev>
In-Reply-To: <572060@nixpkgs.nixlore.dev>
References: <572060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572060/commits/47590b607ea65e4eb52f9bfaaef0a760827023f8
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/connectrpc/connect-go/compare/v1.21.0...v2.0.0

Changelog: https://github.com/connectrpc/connect-go/releases/tag/v2.0.0
---
 .../by-name/pr/protoc-gen-connect-go/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-connect-go/package.nix b/pkgs/by-name/pr/protoc-gen-connect-go/package.nix
index 5c5d16d3a7be..2db62820dc60 100644
--- a/pkgs/by-name/pr/protoc-gen-connect-go/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-connect-go/package.nix
@@ -6,13 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "protoc-gen-connect-go";
-  version = "1.21.0";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  # required for tests
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "connectrpc";
     repo = "connect-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vTwRdX9iJrk4PUlQjuO/geg/T4Z2uDrvsH7lMySdDgc=";
+    hash = "sha256-LN28z4jxLem0w0qavQ62kZuPELBqr+0pMKsdR5aS+Hs=";
   };
 
   vendorHash = "sha256-0XmH9V7Bbuzj//87Ev6KRy6ijsgh7K6JRhhM5WY7K38=";
@@ -21,6 +26,13 @@ buildGoModule (finalAttrs: {
     "cmd/protoc-gen-connect-go"
   ];
 
+  excludedPackages = [
+    # separate go modules
+    "cmd/connect-go-v2-migrate"
+    "internal/example"
+    "internal/conformance"
+  ];
+
   preCheck = ''
     # test all paths
     unset subPackages
