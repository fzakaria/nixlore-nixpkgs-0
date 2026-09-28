From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/33] graphite: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:04 +0000
Message-ID: <568021.patch.cd43c59335eb@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/cd43c59335eba8a98345568785ea7e625503520f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index c478036a63cd..8fa593f36ef7 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -185,12 +185,13 @@ stdenv.mkDerivation (finalAttrs: {
     # which are licensed under the separate Graphite Branding License.
     license = with lib.licenses; [
       asl20
-      {
+      (mkLicense {
+        shortName = "graphite";
         fullName = "Graphite Branding License";
         url = "https://graphite.art/license/#branding";
         free = false;
         redistributable = true;
-      }
+      })
     ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ timon ];
