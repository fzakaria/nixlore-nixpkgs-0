From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmsym: fix build with cmake4
Date: Wed, 08 Oct 2025 14:41:55 +0000
Message-ID: <449952.patch.42732ae60fb9@nixpkgs.nixlore.dev>
In-Reply-To: <449952@nixpkgs.nixlore.dev>
References: <449952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449952/commits/42732ae60fb994eebad1b3d53a359306d05d4034
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmsym/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libmsym/package.nix b/pkgs/by-name/li/libmsym/package.nix
index dd7000941f6a..4a767802c429 100644
--- a/pkgs/by-name/li/libmsym/package.nix
+++ b/pkgs/by-name/li/libmsym/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
+
   meta = with lib; {
     description = "Molecular point group symmetry lib";
     homepage = "https://github.com/mcodev31/libmsym";
