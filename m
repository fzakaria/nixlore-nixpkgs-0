From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: downgrade default to 3.5 LTS
Date: Thu, 17 Sep 2026 15:28:57 +0000
Message-ID: <564262.patch.edee310e8fb5@nixpkgs.nixlore.dev>
In-Reply-To: <564262@nixpkgs.nixlore.dev>
References: <564262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564262/commits/edee310e8fb533732098d92650a580a234a921ed
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.6.x will go out of support in November before branch off.
I suggest this is a simpler change than trying to bring all of the
tree up to 4.x. It's likely that some packages may need to manually
specify such.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab861e43da02..3b364ebf6f4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6327,7 +6327,7 @@ with pkgs;
     libressl_4_3
     ;
 
-  openssl = openssl_3_6;
+  openssl = openssl_3_5;
 
   openssl_oqs = openssl.override {
     providers = [
