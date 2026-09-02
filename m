From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] keybase-gui: mark insecure due to EOL Electron
Date: Wed, 02 Sep 2026 20:26:41 +0000
Message-ID: <559276.patch.66766d517f7c@nixpkgs.nixlore.dev>
In-Reply-To: <559276@nixpkgs.nixlore.dev>
References: <559276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559276/commits/66766d517f7c4fe2233f1568f4f56faa4e7d3029
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed3691fc32945aea055fd2437a10cd84165d0a2f)
---
 pkgs/tools/security/keybase/gui.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index dc3ae3bec622..15e84a06509e 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -158,5 +158,8 @@ stdenv.mkDerivation rec {
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsd3;
+    knownVulnerabilities = [
+      "Uses Electron 28, EOL on 05 Dec 2023. Has many known CVEs"
+    ];
   };
 }
