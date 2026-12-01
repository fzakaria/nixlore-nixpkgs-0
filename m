From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.Euterpea: allow random > 1.3, PortMidi == 0.2.0.1
Date: Tue, 01 Dec 2026 08:30:32 +0000
Message-ID: <596010.patch.1271a28ce907@nixpkgs.nixlore.dev>
In-Reply-To: <596010@nixpkgs.nixlore.dev>
References: <596010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596010/commits/1271a28ce907c48ccc4bdb38f5a65abd66985015
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7e4840d703b8..3d57167d3519 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3195,6 +3195,10 @@ with haskellLib;
   # Needs to be fixed upstream
   haskore = dontCheck (doJailbreak super.haskore);
 
+  # Allow containers >= 0.6 https://github.com/Euterpea/Euterpea2/issues/72
+  # Allow PortMidi == 0.2.0.1 https://github.com/Euterpea/Euterpea2/issues/73
+  Euterpea = doJailbreak super.Euterpea;
+
   # 2025-07-10: Hackage release is outdated, https://github.com/portnov/libssh2-hs/issues/77
   libssh2 = overrideSrc {
     version = "0.2.0.9-unstable-2025-04-03";
