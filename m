From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klibcShrunk: switch to `pname` / `version`
Date: Mon, 26 Jan 2026 06:57:00 +0000
Message-ID: <483889.patch.e7531b75fbf0@nixpkgs.nixlore.dev>
In-Reply-To: <483889@nixpkgs.nixlore.dev>
References: <483889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483889/commits/e7531b75fbf04586f378e6850483fd9ee1e71fda
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/klibc/shrunk.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/klibc/shrunk.nix b/pkgs/os-specific/linux/klibc/shrunk.nix
index 2cff3bcd87ea..9f85cc7290c2 100644
--- a/pkgs/os-specific/linux/klibc/shrunk.nix
+++ b/pkgs/os-specific/linux/klibc/shrunk.nix
@@ -4,8 +4,8 @@ stdenv.mkDerivation {
   # !!! For now, the name has to be exactly as long as the original
   # name due to the sed hackery below.  Once patchelf 0.4 is in the
   # tree, we can do this properly.
-  #name = "${klibc.name}-shrunk";
-  name = klibc.name;
+  #pname = "${klibc.pname}-shrunk";
+  inherit (klibc) pname version;
   buildCommand = ''
     mkdir -p $out/lib
     cp -prd ${klibc.out}/lib/klibc/bin $out/
