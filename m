From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] email: fix compilation with gcc 15
Date: Sun, 11 Jan 2026 14:54:44 +0000
Message-ID: <479048.patch.0b0c1d8437e7@nixpkgs.nixlore.dev>
In-Reply-To: <479048@nixpkgs.nixlore.dev>
References: <479048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479048/commits/0b0c1d8437e7aa3d6d8ef7302df038fe07c5068c
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/email/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/em/email/package.nix b/pkgs/by-name/em/email/package.nix
index 2b168ad5d111..9aba58c1d25f 100644
--- a/pkgs/by-name/em/email/package.nix
+++ b/pkgs/by-name/em/email/package.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation {
     })
   ];
 
+  # opt out of GCC 15's stricter C standards
+  # https://github.com/NixOS/nixpkgs/issues/475479
+  env.NIX_CFLAGS_COMPILE = toString [ "-std=gnu17" ];
+
   buildInputs = [ openssl ];
 
   unpackPhase = ''
