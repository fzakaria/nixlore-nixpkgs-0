From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloodhound: mark as insecure
Date: Wed, 09 Sep 2026 07:32:07 +0000
Message-ID: <561517.patch.dc225a5837c2@nixpkgs.nixlore.dev>
In-Reply-To: <561517@nixpkgs.nixlore.dev>
References: <561517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561517/commits/dc225a5837c227fae94e893bb799c8ea43ec92b0
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 46485bd11107288bd242d34ec46f44e20ec9d4d8)
---
 pkgs/by-name/bl/bloodhound/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index e9bac8137221..839abb971b87 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -138,5 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ akechishiro ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "BloodHound";
+    knownVulnerabilities = [
+      "Upstream is deprecated, using Electron 11 which was EOL in 2021. Consider using bloodhound-ce instead."
+    ];
   };
 })
