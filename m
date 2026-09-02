From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] keybase-gui: mark insecure due to EOL Electron
Date: Wed, 02 Sep 2026 19:59:01 +0000
Message-ID: <559268.patch.ed3691fc3294@nixpkgs.nixlore.dev>
In-Reply-To: <559268@nixpkgs.nixlore.dev>
References: <559268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559268/commits/ed3691fc32945aea055fd2437a10cd84165d0a2f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keybase-gui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ke/keybase-gui/package.nix b/pkgs/by-name/ke/keybase-gui/package.nix
index df4bffcfc302..37f9754616a2 100644
--- a/pkgs/by-name/ke/keybase-gui/package.nix
+++ b/pkgs/by-name/ke/keybase-gui/package.nix
@@ -163,5 +163,8 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsd3;
+    knownVulnerabilities = [
+      "Uses Electron 28, EOL on 05 Dec 2023. Has many known CVEs"
+    ];
   };
 })
