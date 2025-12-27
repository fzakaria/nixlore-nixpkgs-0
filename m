From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autotier: fix build
Date: Sat, 27 Dec 2025 06:41:53 +0000
Message-ID: <474510.patch.018a9ddff269@nixpkgs.nixlore.dev>
In-Reply-To: <474510@nixpkgs.nixlore.dev>
References: <474510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474510/commits/018a9ddff269e1384d6185cf794bcd51f9550204
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autotier/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
index 9da9946f4271..c3d71559d920 100644
--- a/pkgs/by-name/au/autotier/package.nix
+++ b/pkgs/by-name/au/autotier/package.nix
@@ -41,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # Required by rocksdb after 10.7.5
+  env.EXTRA_CFLAGS = "-std=c++20 -fno-char8_t";
+
   buildInputs = [
     rocksdb
     boost
