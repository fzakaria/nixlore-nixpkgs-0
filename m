From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix/libgit2: Unpatch irrelevant fix for quick delivery
Date: Wed, 15 Oct 2025 21:02:58 +0000
Message-ID: <452376.patch.f7b37bf885e4@nixpkgs.nixlore.dev>
In-Reply-To: <452376@nixpkgs.nixlore.dev>
References: <452376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452376/commits/f7b37bf885e475d0ceab580ee9e5b5c7f3c84f14
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since nix does not use this part of libgit2, we can keep it on the
old version and avoid a [rebuild-nixos-tests] impediment.
---
 pkgs/tools/package-management/nix/dependencies.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index ed5a63ce3ecf..7f3b5780607a 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -34,5 +34,12 @@ regular@{
       # only a stripped down version is built which takes a lot less resources to build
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
