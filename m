From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] haskellPackages.clash-protocols: patch for hedgehog 1.7
Date: Sun, 06 Dec 2026 17:00:18 +0000
Message-ID: <598371.patch.f21958365b3a@nixpkgs.nixlore.dev>
In-Reply-To: <598371@nixpkgs.nixlore.dev>
References: <598371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598371/commits/f21958365b3a14601ef6a2b683b1de21c238b2e8
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6e974e762afd..cd3b2dc1db36 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3090,6 +3090,14 @@ with haskellLib;
   # https://github.com/hedgehogqa/haskell-hedgehog-classes/pull/65
   hedgehog-classes = doJailbreak super.hedgehog-classes;
 
+  # 2026-12-07: Allow hedgehog 1.6 and 1.7
+  # https://github.com/clash-lang/clash-protocols/pull/208
+  clash-protocols = appendPatch (fetchpatch {
+    url = "https://github.com/clash-lang/clash-protocols/commit/99a612b190bb1692f3750d130ffce66f5dcf0163.patch";
+    relative = "clash-protocols";
+    hash = "sha256-XOHQhyqyMMXA+w7e5FqI8BHRKJ1skpkrbh+qRM3irK8=";
+  }) super.clash-protocols;
+
   # Missing test files in sdist
   # https://github.com/vmchale/lzlib/issues/1
   lzlib = dontCheck super.lzlib;
