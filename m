From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] homer: remove sample/demo files
Date: Sun, 05 Oct 2025 21:12:45 +0000
Message-ID: <448954.patch.caec41b92171@nixpkgs.nixlore.dev>
In-Reply-To: <448954@nixpkgs.nixlore.dev>
References: <448954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448954/commits/caec41b921718041369350c7be0b5f95a68e6a3a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homer/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
index c73fbab75508..b1c8f9999a7b 100644
--- a/pkgs/by-name/ho/homer/package.nix
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -53,6 +53,10 @@ stdenvNoCC.mkDerivation rec {
     mkdir -p $out
     cp -R dist/* $out/
 
+    # Remove sample/demo files from output
+    rm -f $out/assets/*.yml.dist
+    rm -f $out/assets/*.css.sample
+
     runHook postInstall
   '';
 
