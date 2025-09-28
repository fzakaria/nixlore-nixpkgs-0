From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: fix -lgcc not found error
Date: Sun, 28 Sep 2025 19:57:15 +0000
Message-ID: <446987.patch.1b5f7980a99c@nixpkgs.nixlore.dev>
In-Reply-To: <446987@nixpkgs.nixlore.dev>
References: <446987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446987/commits/1b5f7980a99c530a659329ff18bab737b355254a
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valgrind/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index f15572b5acbf..1fc1ac84a8ea 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -7,6 +7,7 @@
   perl,
   gdb,
   writeScript,
+  gcc-unwrapped,
 }:
 
 stdenv.mkDerivation rec {
@@ -50,7 +51,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gdb
     perl
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [ gcc-unwrapped ];
 
   # Perl is also a native build input.
   nativeBuildInputs = [
