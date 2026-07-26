From: "Akshay Mankar" <axeman@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.arch-web: Jailbreak to allow latest http-client-tls
Date: Sun, 26 Jul 2026 10:53:33 +0000
Message-ID: <545911.patch.5df69cc62169@nixpkgs.nixlore.dev>
In-Reply-To: <545911@nixpkgs.nixlore.dev>
References: <545911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545911/commits/5df69cc621697c7692842b844380f0cef1cacda7
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f911e528c6a1..3514860674a7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -312,6 +312,10 @@ with haskellLib;
   ### END HASKELL-LANGUAGE-SERVER SECTION ###
   ###########################################
 
+  # 2026-07-26: Allow http-client-tls 0.4
+  # https://github.com/berberman/arch-web/pull/20
+  arch-web = doJailbreak super.arch-web;
+
   # network < 3.2.8
   # bound only required when running under WINE: https://github.com/haskell/network/issues/604
   iserv-proxy = doJailbreak super.iserv-proxy;
