From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenbone-feed-sync: enable darwin support
Date: Sat, 24 Oct 2026 16:26:03 +0000
Message-ID: <578370.patch.297c9505cb0f@nixpkgs.nixlore.dev>
In-Reply-To: <578370@nixpkgs.nixlore.dev>
References: <578370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578370/commits/297c9505cb0f1f765fd17da25e9d9fd84661df0c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenbone-feed-sync/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gr/greenbone-feed-sync/package.nix b/pkgs/by-name/gr/greenbone-feed-sync/package.nix
index 9786f0b1a199..89446abfa469 100644
--- a/pkgs/by-name/gr/greenbone-feed-sync/package.nix
+++ b/pkgs/by-name/gr/greenbone-feed-sync/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
   pkgs,
@@ -32,6 +33,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "greenbone.feed.sync" ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Test is os-dependent
+    "test_change"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Tool for downloading the Greenbone Community Feed";
     homepage = "https://github.com/greenbone/greenbone-feed-sync";
