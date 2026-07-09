From: "zinzilulo" <214774502+zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] gnat13Packages.gnatprove: fix aarch64 build
Date: Thu, 09 Jul 2026 10:25:20 +0000
Message-ID: <539937.patch.3cfe668d2f3e@nixpkgs.nixlore.dev>
In-Reply-To: <539937@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937/commits/3cfe668d2f3e74a482cd6fff5d7eb3a47cfb9a91
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the patch to suppress aarch64 warnings that cause the
gnat13Packages.gnatprove build to fail.
---
 pkgs/development/ada-modules/gnatprove/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
index 4a20610f7dca..1710885326cc 100644
--- a/pkgs/development/ada-modules/gnatprove/default.nix
+++ b/pkgs/development/ada-modules/gnatprove/default.nix
@@ -58,6 +58,9 @@ let
       };
       commit_date = "2023-01-05";
       patches = [
+        # Suppress warnings on aarch64: https://github.com/AdaCore/spark2014/issues/54
+        ./0002-mute-aarch64-warnings.patch
+
         # Changes to the GNAT frontend: https://github.com/AdaCore/spark2014/issues/58
         ./0003-Adjust-after-category-change-for-N_Formal_Package_De.patch
       ];
