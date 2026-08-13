From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.steamworkspy: use valveSDK instead of overriding a license
Date: Thu, 13 Aug 2026 15:09:57 +0000
Message-ID: <552323.patch.2740b34dbd71@nixpkgs.nixlore.dev>
In-Reply-To: <552323@nixpkgs.nixlore.dev>
References: <552323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552323/commits/2740b34dbd7166ef055e8dd843c0b5f1daa486a4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/steamworkspy/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/steamworkspy/default.nix b/pkgs/development/python-modules/steamworkspy/default.nix
index 34b7c386bb84..7858c261f1ad 100644
--- a/pkgs/development/python-modules/steamworkspy/default.nix
+++ b/pkgs/development/python-modules/steamworkspy/default.nix
@@ -65,12 +65,7 @@ buildPythonPackage {
     license = with lib.licenses; [
       mit
       # For steamworks headers and libsteamapi.so
-      (
-        unfreeRedistributable
-        // {
-          url = "https://partner.steamgames.com/documentation/sdk_access_agreement";
-        }
-      )
+      valveSDK
     ];
     # steamworksSrc is x86_64-linux only
     platforms = [ "x86_64-linux" ];
