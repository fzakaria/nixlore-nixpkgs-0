From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix*: set meta.donationPage
Date: Mon, 01 Jun 2026 07:51:02 +0000
Message-ID: <526654.patch.9313f44ca70c@nixpkgs.nixlore.dev>
In-Reply-To: <526654@nixpkgs.nixlore.dev>
References: <526654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526654/commits/9313f44ca70c5f18c656ea3d368b508ae0d1943a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good software is worth supporting.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../package-management/nix/modular/packaging/components.nix      | 1 +
 .../package-management/nix/modular/packaging/everything.nix      | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/tools/package-management/nix/modular/packaging/components.nix b/pkgs/tools/package-management/nix/modular/packaging/components.nix
index 4efc2239670c..8022ad9400cb 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/components.nix
@@ -190,6 +190,7 @@ let
     pos = builtins.unsafeGetAttrPos "pname" prevAttrs;
     meta = prevAttrs.meta or { } // {
       homepage = prevAttrs.meta.homepage or "https://nixos.org/nix";
+      donationPage = prevAttrs.meta.donationPage or "https://nixos.org/donate/";
       longDescription =
         prevAttrs.longDescription or ''
           Nix is a powerful package manager for mainly Linux and other Unix systems that
diff --git a/pkgs/tools/package-management/nix/modular/packaging/everything.nix b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
index b37568ec7056..933002bb0f5b 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
@@ -240,6 +240,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Nix package manager";
     longDescription = nix-cli.meta.longDescription;
     homepage = nix-cli.meta.homepage;
+    donationPage = nix-cli.meta.donationPage;
     license = nix-cli.meta.license;
     teams = teams;
     platforms = nix-cli.meta.platforms;
