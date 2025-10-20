From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toxvpn: fix build with cmake4
Date: Mon, 20 Oct 2025 17:23:29 +0000
Message-ID: <453918.patch.d6d9fdd74279@nixpkgs.nixlore.dev>
In-Reply-To: <453918@nixpkgs.nixlore.dev>
References: <453918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453918/commits/d6d9fdd74279f8910b6bf83989b460d4d8a05ece
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toxvpn/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/to/toxvpn/package.nix b/pkgs/by-name/to/toxvpn/package.nix
index 971d533404ef..60cab8acab30 100644
--- a/pkgs/by-name/to/toxvpn/package.nix
+++ b/pkgs/by-name/to/toxvpn/package.nix
@@ -37,6 +37,11 @@ stdenv.mkDerivation {
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "-DSYSTEMD=1" ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   postInstall = "cp ${./bootstrap.json} $out/share/toxvpn/";
 
   installCheckPhase = "$out/bin/toxvpn -h";
