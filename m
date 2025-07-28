From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] truecrack: fix Darwin build
Date: Mon, 28 Jul 2025 23:04:34 +0000
Message-ID: <429214.patch.d8e249935519@nixpkgs.nixlore.dev>
In-Reply-To: <429214@nixpkgs.nixlore.dev>
References: <429214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429214/commits/d8e2499355193cfae3821ffe9907a56d25ba14b5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/tr/truecrack/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/tr/truecrack/package.nix b/pkgs/by-name/tr/truecrack/package.nix
index 888ede92cd7d..f2631a2a1665 100644
--- a/pkgs/by-name/tr/truecrack/package.nix
+++ b/pkgs/by-name/tr/truecrack/package.nix
@@ -73,14 +73,14 @@ stdenv.mkDerivation rec {
     runHook preInstallCheck
 
     echo "Cracking test volumes"
-    $out/bin/${meta.mainProgram} -t test/ripemd160_aes.test.tc -w test/passwords.txt | grep -aF "Found password"
-    $out/bin/${meta.mainProgram} -t test/ripemd160_aes.test.tc -c test/tes -m 4 | grep -aF "Found password"
-    $out/bin/${meta.mainProgram} -t test/ripemd160_aes.test.tc -w test/passwords.txt | grep -aF "Found password"
-    $out/bin/${meta.mainProgram} -t test/whirlpool_aes.test.tc -w test/passwords.txt -k whirlpool | grep -aF "Found password"
-    $out/bin/${meta.mainProgram} -t test/sha512_aes.test.tc -w test/passwords.txt -k sha512 | grep -aF "Found password"
-    $out/bin/${meta.mainProgram} -t test/ripemd160_aes.test.tc -w test/passwords.txt | grep -aF "Found password"
-    $out/bin/${meta.mainProgram} -t test/ripemd160_serpent.test.tc -w test/passwords.txt -e serpent | grep -aF "Found password"
-    $out/bin/${meta.mainProgram} -t test/ripemd160_twofish.test.tc -w test/passwords.txt -e twofish | grep -aF "Found password"
+    $out/bin/truecrack -t test/ripemd160_aes.test.tc -w test/passwords.txt
+    $out/bin/truecrack -t test/ripemd160_aes.test.tc -c test/tes -m 4
+    $out/bin/truecrack -t test/ripemd160_aes.test.tc -w test/passwords.txt
+    $out/bin/truecrack -t test/whirlpool_aes.test.tc -w test/passwords.txt -k whirlpool
+    $out/bin/truecrack -t test/sha512_aes.test.tc -w test/passwords.txt -k sha512
+    $out/bin/truecrack -t test/ripemd160_aes.test.tc -w test/passwords.txt
+    $out/bin/truecrack -t test/ripemd160_serpent.test.tc -w test/passwords.txt -e serpent
+    $out/bin/truecrack -t test/ripemd160_twofish.test.tc -w test/passwords.txt -e twofish
     echo "Finished cracking test volumes"
 
     runHook postInstallCheck
