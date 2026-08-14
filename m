From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] keybase-gui: Mark as insecure due to EOL vendored Electron
Date: Fri, 14 Aug 2026 19:53:51 +0000
Message-ID: <552746.patch.fe208fc94afd@nixpkgs.nixlore.dev>
In-Reply-To: <552746@nixpkgs.nixlore.dev>
References: <552746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552746/commits/fe208fc94afd1813579d2985c67ffd21b1397f45
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase/gui.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index dc3ae3bec622..ae31263feed4 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -158,5 +158,9 @@ stdenv.mkDerivation rec {
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsd3;
+    # https://github.com/keybase/client/blob/19f9cfeddb22d7206404987aed5300bfd667d7df/shared/package.json#L172
+    knownVulnerabilities = [
+      "Electron 23 is EOL"
+    ];
   };
 }
