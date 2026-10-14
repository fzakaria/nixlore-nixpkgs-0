From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.ktnef: fix build, for real this time
Date: Wed, 14 Oct 2026 12:19:07 +0000
Message-ID: <573989.patch.e23fbe08f945@nixpkgs.nixlore.dev>
In-Reply-To: <573989@nixpkgs.nixlore.dev>
References: <573989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573989/commits/e23fbe08f9456a7f3fae69b52bcef1c3ce56850a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was supposed to be in the Plasma 6.8 PR but I am stupid.
---
 pkgs/kde/gear/ktnef/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/ktnef/default.nix b/pkgs/kde/gear/ktnef/default.nix
index 81bd5c70b616..9d4f0c51afd3 100644
--- a/pkgs/kde/gear/ktnef/default.nix
+++ b/pkgs/kde/gear/ktnef/default.nix
@@ -1,4 +1,9 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  kcalutils,
+}:
 mkKdeDerivation {
   pname = "ktnef";
+
+  extraBuildInputs = [ kcalutils ];
 }
