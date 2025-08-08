From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reiserfsprogs: split lib/dev/man files into separate outputs
Date: Fri, 08 Aug 2025 06:11:01 +0000
Message-ID: <431928.patch.17af5f2c2b8b@nixpkgs.nixlore.dev>
In-Reply-To: <431928@nixpkgs.nixlore.dev>
References: <431928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431928/commits/17af5f2c2b8bfdaa7e3131b2bc0c1841514995e6
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reiserfsprogs/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/re/reiserfsprogs/package.nix b/pkgs/by-name/re/reiserfsprogs/package.nix
index 68aaafcf0318..1ef75776c34f 100644
--- a/pkgs/by-name/re/reiserfsprogs/package.nix
+++ b/pkgs/by-name/re/reiserfsprogs/package.nix
@@ -12,6 +12,13 @@ stdenv.mkDerivation rec {
   pname = "reiserfsprogs";
   version = "3.6.27";
 
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+    "man"
+  ];
+
   src = fetchurl {
     url = "https://www.kernel.org/pub/linux/kernel/people/jeffm/reiserfsprogs/v${version}/${pname}-${version}.tar.xz";
     hash = "sha256-DpW2f6d0ajwtWRRem5wv60pr5ShT6DtJexgurlCOYuM=";
