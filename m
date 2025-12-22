From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox: patch high cpu usage with NAT networking
Date: Mon, 22 Dec 2025 02:47:57 +0000
Message-ID: <473146.patch.7a8966101b19@nixpkgs.nixlore.dev>
In-Reply-To: <473146@nixpkgs.nixlore.dev>
References: <473146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473146/commits/7a8966101b199692221458b20fbdc761ff585fad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/VirtualBox/virtualbox/issues/356
(cherry picked from commit 17f18f4fd578c68c2feff493c873b853acaed639)
---
 pkgs/applications/virtualization/virtualbox/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 3694ae88d1e5..68e87ce9b798 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -231,6 +231,14 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://salsa.debian.org/pkg-virtualbox-team/virtualbox/-/raw/8028d88e6876ca5977de13c58b54e243229efe98/debian/patches/16-no-update.patch";
         hash = "sha256-AGtFsRjwd8Yw296eqX3NC2TUptAhpFTRaOMutiheQ6Y=";
       })
+      # NAT network shouldn't fully saturate one CPU
+      # https://github.com/VirtualBox/virtualbox/issues/356
+      (fetchpatch {
+        name = "vbox-nat-cpu.patch";
+        url = "https://github.com/VirtualBox/virtualbox/commit/efa378dadd192af8fbce331e9ec66fb36d65ad3d.diff";
+        hash = "sha256-7u3kSszv77leZdMs911TzAchU5mBqmNpgvuZDQaY9To=";
+        hunks = [ "2-" ];
+      })
     ]
     ++ [ ./extra_symbols.patch ]
     # When hardening is enabled, we cannot use wrapQtApp to ensure that VirtualBoxVM sees
