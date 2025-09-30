From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] toml11: fix cygwin build
Date: Tue, 30 Sep 2025 16:25:09 +0000
Message-ID: <447520.patch.5f9b03e88674@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/5f9b03e886743c6336bd30011cdb10568ff71fa2
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toml11/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
index dd5924edd489..5527949ee13c 100644
--- a/pkgs/by-name/to/toml11/package.nix
+++ b/pkgs/by-name/to/toml11/package.nix
@@ -38,7 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   cmakeFlags = [
     (lib.cmakeBool "TOML11_BUILD_TOML_TESTS" finalAttrs.finalPackage.doCheck)
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isCygwin (
+    lib.cmakeFeature "CMAKE_CXX_FLAGS" "-D_POSIX_C_SOURCE=200809L"
+  );
+
   checkInputs = [
     doctest
     nlohmann_json
