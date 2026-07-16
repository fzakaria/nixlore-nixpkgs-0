From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.json: Init at 0.1.2
Date: Thu, 16 Jul 2026 07:18:49 +0000
Message-ID: <542490.patch.b920851ee8ec@nixpkgs.nixlore.dev>
In-Reply-To: <542490@nixpkgs.nixlore.dev>
References: <542490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542490/commits/b920851ee8ec5aefff495628f2ac7f929c9c5c7a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cad704c42aef88ffe7cca9448e087873e72e2f6d)
---
 pkgs/development/lua-modules/json/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/lua-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/lua-modules/json/default.nix

diff --git a/pkgs/development/lua-modules/json/default.nix b/pkgs/development/lua-modules/json/default.nix
new file mode 100644
index 000000000000..9485c5c4eef1
--- /dev/null
+++ b/pkgs/development/lua-modules/json/default.nix
@@ -0,0 +1,34 @@
+{
+  buildLuaPackage,
+  fetchFromGitHub,
+  lib,
+  lua,
+}:
+
+buildLuaPackage rec {
+  pname = "json";
+  version = "0.1.2";
+  src = fetchFromGitHub {
+    owner = "rxi";
+    repo = "json.lua";
+    rev = "v${version}";
+    hash = "sha256-JSKMxF5NSHW3QaELFPWm1sx7kHmOXEPsUkM3i/px7Gk=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/lua/${lua.luaversion}
+    cp -r json.lua $out/share/lua/${lua.luaversion}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/rxi/json.lua";
+    description = "A lightweight JSON library for Lua";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 91ba3125b977..c22b3ff859d8 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -113,6 +113,8 @@ rec {
 
   image-nvim = callPackage ../development/lua-modules/image-nvim { };
 
+  json = callPackage ../development/lua-modules/json { };
+
   lua-https = callPackage ../development/lua-modules/lua-https { };
 
   lua-pam = callPackage (
