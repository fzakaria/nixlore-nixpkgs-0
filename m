From: "Zeremonienmeister Berber Aab" <git@zmberber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exactaudiocopy: fetch cygwin DLL from the Internet Archive
Date: Fri, 13 Nov 2026 18:48:39 +0000
Message-ID: <587799.patch.50ec29096ac6@nixpkgs.nixlore.dev>
In-Reply-To: <587799@nixpkgs.nixlore.dev>
References: <587799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587799/commits/50ec29096ac6c37cc90f62746be24271f7e39b7a
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exactaudiocopy/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exactaudiocopy/package.nix b/pkgs/by-name/ex/exactaudiocopy/package.nix
index ad012b56dea6..748219a3e48c 100644
--- a/pkgs/by-name/ex/exactaudiocopy/package.nix
+++ b/pkgs/by-name/ex/exactaudiocopy/package.nix
@@ -21,7 +21,13 @@ let
   };
 
   cygwin = fetchurl {
-    url = "https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/cygwin-3.6.6-1-x86_64.tar.xz";
+    # Cygwin's mirrors prune old releases, so a pinned file will eventually
+    # be unavailable and break future builds.  This package is unfree, so it is
+    # not cached by Hydra.
+    # We here use an archived version from archive.org, which keeps old releases
+    # available.  EAC does not receive regular updates, so this older version
+    # will probably not cause any problems.
+    url = "https://web.archive.org/web/2id_/https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/cygwin-3.6.6-1-x86_64.tar.xz";
     hash = "sha256-xcgYjfVB9dF0twGC1ww7r4NCPHT/+aEk1CMmS7ndJuA=";
   };
 
