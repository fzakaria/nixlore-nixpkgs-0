From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binutils: fix cygwin build
Date: Fri, 02 Jan 2026 16:59:22 +0000
Message-ID: <476298.patch.298efd82dd6e@nixpkgs.nixlore.dev>
In-Reply-To: <476298@nixpkgs.nixlore.dev>
References: <476298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476298/commits/298efd82dd6eb5b2534d20e677c0d3ab6bec69cb
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 3642e3c24a53..d632b1ade6ea 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -19,7 +19,9 @@ in
 
   enableGold ? withGold stdenv.targetPlatform,
   enableGoldDefault ? false,
-  enableShared ? !stdenv.hostPlatform.isStatic,
+  # shared lib linking fails on cygwin due to multiple definitions
+  # https://cygwin.com/cgit/cygwin-packages/binutils/blame/binutils.cygport
+  enableShared ? (!stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isCygwin),
   # WARN: Enabling all targets increases output size to a multiple.
   withAllTargets ? false,
 }:
