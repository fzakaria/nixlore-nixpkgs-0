From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.Euterpea: allow random > 1.3, PortMidi == 0.2.0.1
Date: Tue, 01 Dec 2026 18:06:56 +0000
Message-ID: <596206.patch.613286d7a48f@nixpkgs.nixlore.dev>
In-Reply-To: <596206@nixpkgs.nixlore.dev>
References: <596206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596206/commits/613286d7a48f55a73154b9b2784a19e57570d4fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1271a28ce907c48ccc4bdb38f5a65abd66985015)
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c3929f9bb9bf..bf3bf6b962ba 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3209,6 +3209,10 @@ with haskellLib;
   # Needs to be fixed upstream
   haskore = dontCheck (doJailbreak super.haskore);
 
+  # Allow containers >= 0.6 https://github.com/Euterpea/Euterpea2/issues/72
+  # Allow PortMidi == 0.2.0.1 https://github.com/Euterpea/Euterpea2/issues/73
+  Euterpea = doJailbreak super.Euterpea;
+
   # 2025-07-10: Hackage release is outdated, https://github.com/portnov/libssh2-hs/issues/77
   libssh2 = overrideSrc {
     version = "0.2.0.9-unstable-2025-04-03";
