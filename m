From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse: enable strictDeps, structuredAttrs
Date: Mon, 30 Nov 2026 14:54:59 +0000
Message-ID: <595607.patch.eec62b5cc052@nixpkgs.nixlore.dev>
In-Reply-To: <595607@nixpkgs.nixlore.dev>
References: <595607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595607/commits/eec62b5cc052f2172a13e6889394301486b18598
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/discourse/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 9cf0f8b447d6..af6a5aa276ab 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -12,6 +12,7 @@
 
   defaultGemConfig,
   ruby_3_4,
+  bashNonInteractive,
   pkg-config,
   oniguruma,
   fetchzip,
@@ -168,6 +169,8 @@ let
     runCommand "discourse-rake"
       {
         nativeBuildInputs = [ makeWrapper ];
+        strictDeps = true;
+        __structuredAttrs = true;
       }
       ''
         mkdir -p $out/bin
@@ -486,11 +489,15 @@ let
     inherit version src;
 
     buildInputs = [
+      bashNonInteractive
       rubyEnv
       rubyEnv.wrappedRuby
       rubyEnv.bundler
     ];
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     patches = [
       # Load a separate NixOS site settings file
       ./nixos_defaults.patch
