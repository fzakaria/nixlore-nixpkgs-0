From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/48] nss: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:39 +0000
Message-ID: <573073.patch.660dc5efbe07@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/660dc5efbe074ede42133d3cf48e81632d8dc3b5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index ac0f11d02d85..d202da4b354b 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -10,6 +10,7 @@
   fetchFromGitHub,
   nspr,
   perl,
+  python3,
   installShellFiles,
   zlib,
   sqlite,
@@ -46,7 +47,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     perl
     ninja
-    (buildPackages.python3.withPackages (ps: with ps; [ gyp ]))
+    (python3.withPackages (ps: with ps; [ gyp ]))
     installShellFiles
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
