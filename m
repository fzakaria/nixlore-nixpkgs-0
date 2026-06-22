From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reticulum-go: 0.9.5 -> 0.9.6
Date: Mon, 22 Jun 2026 15:41:43 +0000
Message-ID: <534279.patch.cf231f77959c@nixpkgs.nixlore.dev>
In-Reply-To: <534279@nixpkgs.nixlore.dev>
References: <534279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534279/commits/cf231f77959c1f292838571ac0a70c85f795bd58
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Quad4-Software/Reticulum-Go/compare/v0.9.5...v0.9.6

Changelog: https://github.com/Quad4-Software/Reticulum-Go/releases/tag/v0.9.6
---
 pkgs/by-name/re/reticulum-go/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reticulum-go/package.nix b/pkgs/by-name/re/reticulum-go/package.nix
index 0b5c456d1b26..1c0bd5a902da 100644
--- a/pkgs/by-name/re/reticulum-go/package.nix
+++ b/pkgs/by-name/re/reticulum-go/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "reticulum-go";
-  version = "0.9.5";
+  version = "0.9.6";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -15,9 +15,15 @@ buildGoModule (finalAttrs: {
     owner = "Quad4-Software";
     repo = "Reticulum-Go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LszknSPyZRE/uGy5jSmKAmi+oBargjN+AgbT8QJ3hug=";
+    hash = "sha256-Rji6MJQAN48zKsLHQS8ukbi9pWjHPEbezXJu/700HZs=";
   };
 
+  # TODO: Remove this when https://github.com/NixOS/nixpkgs/pull/527289 has landed in `master`
+  postPatch = ''
+    substituteInPlace go.mod \
+      --replace-fail "1.26.4" "1.26.3"
+  '';
+
   vendorHash = null;
 
   subPackages = [ "cmd/reticulum-go" ];
