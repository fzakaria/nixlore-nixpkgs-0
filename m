From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: use default configure platform when build cannot execute host
Date: Fri, 16 Jan 2026 16:18:09 +0000
Message-ID: <480741.patch.cc0350e66cd9@nixpkgs.nixlore.dev>
In-Reply-To: <480741@nixpkgs.nixlore.dev>
References: <480741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480741/commits/cc0350e66cd9aa6117403d3827064b1981866bad
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 62aa85f9b7aa..920aed9acc74 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -211,7 +211,10 @@ let
   # Including it then would cause needless mass rebuilds.
   #
   # TODO(@Ericson2314): Make [ "build" "host" ] always the default / resolve #87909
-  useDefaultConfigurePlatforms = hostPlatform != buildPlatform || config.configurePlatformsByDefault;
+  useDefaultConfigurePlatforms =
+    !lib.systems.equals hostPlatform buildPlatform
+    || !buildPlatform.canExecute hostPlatform
+    || config.configurePlatformsByDefault;
   defaultConfigurePlatforms = optionals useDefaultConfigurePlatforms [
     "build"
     "host"
