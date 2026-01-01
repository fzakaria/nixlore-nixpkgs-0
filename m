From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unrtf: fix build with gcc 15
Date: Thu, 01 Jan 2026 02:00:05 +0000
Message-ID: <475764.patch.6c9533a6fba0@nixpkgs.nixlore.dev>
In-Reply-To: <475764@nixpkgs.nixlore.dev>
References: <475764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475764/commits/6c9533a6fba0c073b131133ea591f058b9edd05c
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrtf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/un/unrtf/package.nix b/pkgs/by-name/un/unrtf/package.nix
index ec986657c241..0657563f8012 100644
--- a/pkgs/by-name/un/unrtf/package.nix
+++ b/pkgs/by-name/un/unrtf/package.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
   pname = "unrtf";
   version = "0.21.10";
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   src = fetchurl {
     url = "https://ftp.gnu.org/gnu/${pname}/${pname}-${version}.tar.gz";
     sha256 = "1bil6z4niydz9gqm2j861dkxmqnpc8m7hvidsjbzz7x63whj17xl";
