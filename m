From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dartsim: fix build on darwin (whitespace in a literal operator deprecated)
Date: Wed, 05 Nov 2025 08:02:33 +0000
Message-ID: <458755.patch.f3a46097839a@nixpkgs.nixlore.dev>
In-Reply-To: <458755@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755/commits/f3a46097839af662d88be974868d4937950ce211
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dartsim/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
index 1eb85897e2a7..ae6dc479f1d9 100644
--- a/pkgs/by-name/da/dartsim/package.nix
+++ b/pkgs/by-name/da/dartsim/package.nix
@@ -142,6 +142,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   pythonImportsCheck = [ "dartpy" ];
 
+  # fix build error on darwin identifier 'xxx' preceded by whitespace in a literal operator declaration is deprecated
+  CXXFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin [ "-Wno-deprecated-literal-operator" ];
+
   cmakeFlags = [
     (lib.cmakeBool "DART_VERBOSE" true)
     (lib.cmakeBool "DART_BUILD_DARTPY" pythonSupport)
