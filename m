From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-cpp: fix CMake target include dirs
Date: Sat, 13 Sep 2025 10:23:14 +0000
Message-ID: <442584.patch.8fd6d01f7e0b@nixpkgs.nixlore.dev>
In-Reply-To: <442584@nixpkgs.nixlore.dev>
References: <442584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442584/commits/8fd6d01f7e0b8938b7af84456c79243263488108
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Tobias Mayer <tobim@fastmail.fm>
---
 pkgs/by-name/op/opentelemetry-cpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index ea9ed98849cf..fcb3614180df 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -85,6 +85,11 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  postInstall = ''
+    substituteInPlace $out/lib/cmake/opentelemetry-cpp/opentelemetry-cpp*-target.cmake \
+      --replace-quiet "\''${_IMPORT_PREFIX}/include" "$dev/include"
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
