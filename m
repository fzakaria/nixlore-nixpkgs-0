From: "Jasi" <jawsi@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] muvm: simplify wrapper code
Date: Sun, 21 Dec 2025 01:56:05 +0000
Message-ID: <472855.patch.d1a0237f7896@nixpkgs.nixlore.dev>
In-Reply-To: <472855@nixpkgs.nixlore.dev>
References: <472855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472855/commits/d1a0237f789632fe9cdd4f9b9268d0741ce0cf86
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muvm/package.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
index 44a8fb3e3c37..09e92b4bdee4 100644
--- a/pkgs/by-name/mu/muvm/package.nix
+++ b/pkgs/by-name/mu/muvm/package.nix
@@ -24,24 +24,26 @@ let
       coreutils
     ];
     text = ''
-      if [[ ! -f /etc/NIXOS ]]; then exit; fi
-
-      ln -s /run/muvm-host/run/current-system /run/current-system
-      # Only create the symlink if that path exists on the host and is a directory.
-      if [[ -d /run/muvm-host/run/opengl-driver ]]; then ln -s /run/muvm-host/run/opengl-driver /run/opengl-driver; fi
+      if [[ -f /etc/NIXOS ]]; then
+        ln -s /run/muvm-host/run/current-system /run/current-system
+        if [[ -d /run/muvm-host/run/opengl-driver ]]; then
+           ln -s /run/muvm-host/run/opengl-driver /run/opengl-driver
+        fi
+      fi
     '';
   };
-  binPath = [
-    dhcpcd
-    passt
-    (placeholder "out")
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [ fex ];
   wrapArgs = lib.escapeShellArgs [
     "--prefix"
     "PATH"
     ":"
-    (lib.makeBinPath binPath)
+    (lib.makeBinPath (
+      [
+        dhcpcd
+        passt
+        (placeholder "out")
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isAarch64 [ fex ]
+    ))
     "--add-flags"
     "--execute-pre=${lib.getExe initScript}"
   ];
