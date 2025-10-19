From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix/libgit2: Unpatch irrelevant fix for quick delivery
Date: Sun, 19 Oct 2025 15:24:44 +0000
Message-ID: <453551.patch.608b4c8c9cca@nixpkgs.nixlore.dev>
In-Reply-To: <453551@nixpkgs.nixlore.dev>
References: <453551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453551/commits/608b4c8c9cca7c7ca405f9e51abd1ef0c8e4b996
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since nix does not use this part of libgit2, we can keep it on the
old version and avoid a [rebuild-nixos-tests] impediment.

(cherry picked from commit f7b37bf885e475d0ceab580ee9e5b5c7f3c84f14)
---
 pkgs/tools/package-management/nix/dependencies.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index 281b1f6c390c..85d9fb7f6530 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -81,5 +81,12 @@ regular@{
           # only a stripped down version is build which takes a lot less resources to build
           requiredSystemFeatures = [ ];
         };
+
+    libgit2 = pkgs.libgit2.overrideAttrs (old: {
+      # Drop the SSH buffer overflow patch to avoid rebuilding Nix
+      patches = lib.filter (p: !lib.hasSuffix "fix-ssh-custom-heap-buffer-overflow.patch" (toString p)) (
+        old.patches or [ ]
+      );
+    });
   };
 }
