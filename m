From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-away: fix updateScript
Date: Sat, 08 Nov 2025 04:27:03 +0000
Message-ID: <459654.patch.c2d1ffcc3d24@nixpkgs.nixlore.dev>
In-Reply-To: <459654@nixpkgs.nixlore.dev>
References: <459654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459654/commits/c2d1ffcc3d2412a279e8050b4108d783581422f0
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-away/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-away/package.nix b/pkgs/by-name/go/go-away/package.nix
index 612fe330b962..55b31be7e04b 100644
--- a/pkgs/by-name/go/go-away/package.nix
+++ b/pkgs/by-name/go/go-away/package.nix
@@ -61,7 +61,10 @@ buildGoModule (finalAttrs: {
   passthru.updateScript = nix-update-script {
     # the main repository does not have the releases feed enabled, so use the
     # codeberg mirror
-    url = "https://codeberg.org/gone/go-away";
+    extraArgs = [
+      "--url"
+      "https://codeberg.org/gone/go-away"
+    ];
   };
 
   meta = {
