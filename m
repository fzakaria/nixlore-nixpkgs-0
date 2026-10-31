From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourseAllPlugins.rubyEnv: fix forced system libraries
Date: Sat, 31 Oct 2026 02:55:58 +0000
Message-ID: <581243.patch.6f763a82929c@nixpkgs.nixlore.dev>
In-Reply-To: <581243@nixpkgs.nixlore.dev>
References: <581243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581243/commits/6f763a82929c063c9ae00f6f9cacaf823709528f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/discourse/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 4d7fca9d75bf..56a6e3732143 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -12,6 +12,8 @@
 
   defaultGemConfig,
   ruby_3_4,
+  pkg-config,
+  oniguruma,
   fetchzip,
   gzip,
   gnutar,
@@ -250,10 +252,15 @@ let
           nativeBuildInputs = [
             cargo
             rustc
+            pkg-config
             rustPlatform.cargoSetupHook
             rustPlatform.bindgenHook
           ];
 
+          buildInputs = [
+            oniguruma
+          ];
+
           disallowedReferences = [
             rustc.unwrapped
           ];
