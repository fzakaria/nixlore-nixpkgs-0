From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruffle: 0.7.1 -> 0.8.0
Date: Tue, 24 Nov 2026 16:56:14 +0000
Message-ID: <592641.patch.9a473d7ec55c@nixpkgs.nixlore.dev>
In-Reply-To: <592641@nixpkgs.nixlore.dev>
References: <592641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592641/commits/9a473d7ec55c547b45c185dd21595143acd4b840
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ru/ruffle/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 2bf03ad84708..f14a4bac4f1f 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -30,13 +30,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruffle";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "ruffle-rs";
     repo = "ruffle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GCpsJKpiJg+kR4y6eCkW5RaHSc1b6pf8w/S08zt//Do=";
+    hash = "sha256-O4wOQB+kxYQ4YhYILspP3EKn9ONyT/BmSgmK4+w7el4=";
   };
 
   postPatch =
@@ -48,16 +48,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     in
     ''
       substituteInPlace video/external/src/decoder/openh264.rs \
-        --replace-fail "OpenH264Version(2, 4, 1)" \
+        --replace-fail "OpenH264Version(2, 7, 0)" \
                        "OpenH264Version(${major}, ${minor}, ${patch})"
     '';
 
-  cargoHash = "sha256-fTfd7z98eaZabXUyi1FUWBW9HdF2geZNxfANJrkzuPE=";
+  cargoHash = "sha256-+rqEhYd0Jiue+8BAw7aLfu5kVxtr2u16MDoiLcfoxsk=";
   cargoBuildFlags = lib.optional withRuffleTools "--workspace";
 
   env =
     let
-      commitDate = "2026-09-06";
+      commitDate = "2026-11-19";
     in
     {
       VERGEN_IDEMPOTENT = "1";
