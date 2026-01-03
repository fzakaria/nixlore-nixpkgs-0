From: "Eldon Stegall" <eldon@eldondev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xinetd: fix build (#476485)
Date: Sat, 03 Jan 2026 03:37:37 +0000
Message-ID: <476490.patch.e160de05ce40@nixpkgs.nixlore.dev>
In-Reply-To: <476490@nixpkgs.nixlore.dev>
References: <476490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476490/commits/e160de05ce40652179032dbac94646d5f1610a36
X-GitHub-Login: eldondev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xinetd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xi/xinetd/package.nix b/pkgs/by-name/xi/xinetd/package.nix
index 9deff58cf1d2..8dfcea649641 100644
--- a/pkgs/by-name/xi/xinetd/package.nix
+++ b/pkgs/by-name/xi/xinetd/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   buildInputs = [
     libtirpc
   ];
