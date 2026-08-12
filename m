From: "Michael Eden" <meden@squareup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scroll-reverser: fix "app is damaged" error on launch
Date: Wed, 12 Aug 2026 15:06:17 +0000
Message-ID: <551917.patch.447cf8899a07@nixpkgs.nixlore.dev>
In-Reply-To: <551917@nixpkgs.nixlore.dev>
References: <551917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551917/commits/447cf8899a073025a10914affc3ed29e8b0e8719
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scroll-reverser/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scroll-reverser/package.nix b/pkgs/by-name/sc/scroll-reverser/package.nix
index df6875e0f672..2120f95906b8 100644
--- a/pkgs/by-name/sc/scroll-reverser/package.nix
+++ b/pkgs/by-name/sc/scroll-reverser/package.nix
@@ -21,7 +21,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p "$out/Applications"
-    unzip -d "$out/Applications" $src
+    # Extra `._*` files break apple signature
+    unzip $src -x '*/._*' -d "$out/Applications"
 
     runHook postInstall
   '';
