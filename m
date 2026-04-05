From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] podman: remove runc from the default extraRuntimes
Date: Sun, 05 Apr 2026 03:50:07 +0000
Message-ID: <506856.patch.b0c7874f9676@nixpkgs.nixlore.dev>
In-Reply-To: <506856@nixpkgs.nixlore.dev>
References: <506856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506856/commits/b0c7874f96760374af7399f79ab4b5346fb07c47
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 083be6936eab..1ea96a60b0d8 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -19,10 +19,9 @@
   replaceVars,
   extraPackages ? [ ],
   crun,
-  runc,
   krunkit,
   conmon,
-  extraRuntimes ? lib.optionals stdenv.hostPlatform.isLinux [ runc ], # e.g.: runc, gvisor, youki
+  extraRuntimes ? [ ], # e.g.: runc, gvisor, youki
   fuse-overlayfs,
   util-linuxMinimal,
   nftables,
