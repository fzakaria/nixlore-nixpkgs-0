From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tf2pulumi: drop
Date: Sun, 21 Dec 2025 17:44:47 +0000
Message-ID: <473034.patch.1f28898e147f@nixpkgs.nixlore.dev>
In-Reply-To: <473034@nixpkgs.nixlore.dev>
References: <473034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473034/commits/1f28898e147f12e9ee98cbe5b6fa6d2d58c3f2bd
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tf2pulumi/package.nix | 35 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/tf/tf2pulumi/package.nix

diff --git a/pkgs/by-name/tf/tf2pulumi/package.nix b/pkgs/by-name/tf/tf2pulumi/package.nix
deleted file mode 100644
index 4d8237951d94..000000000000
--- a/pkgs/by-name/tf/tf2pulumi/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "tf2pulumi";
-  version = "0.12.0";
-
-  src = fetchFromGitHub {
-    owner = "pulumi";
-    repo = "tf2pulumi";
-    rev = "v${version}";
-    sha256 = "sha256-i6nK1AEnQY47ro6tNDBExdcb9WvltY/21FVrVaiSTvo=";
-  };
-
-  vendorHash = "sha256-x7GAkbvhML2VUQ9/zitrTBBiy9lISb3iTx6yn5WbEig=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/pulumi/tf2pulumi/version.Version=${src.rev}"
-  ];
-
-  subPackages = [ "." ];
-
-  meta = {
-    description = "Convert Terraform projects to Pulumi TypeScript programs";
-    mainProgram = "tf2pulumi";
-    homepage = "https://www.pulumi.com/tf2pulumi/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mausch ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 50ebf60ae40f..9a6b1fe1a525 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1595,6 +1595,7 @@ mapAliases {
   texinfo4 = throw "'texinfo4' has been removed in favor of the latest version"; # Added 2025-06-08
   textual-paint = throw "'textual-paint' has been removed as it is broken"; # Added 2025-09-10
   tezos-rust-libs = throw "ligo has been removed from nixpkgs for lack of maintenance"; # Added 2025-06-03
+  tf2pulumi = throw "'tf2pulumi' has been removed because upstream removed the repo. Consider using https://github.com/pulumi/pulumi-converter-terraform instead"; # Added 2025-12-21
   tfplugindocs = throw "'tfplugindocs' has been renamed to/replaced by 'terraform-plugin-docs'"; # Converted to throw 2025-10-27
   thefuck = throw "'thefuck' has been removed due to lack of maintenance upstream and incompatible with python 3.12+. Consider using 'pay-respects' instead"; # Added 2025-05-30
   theLoungePlugins = throw "'theLoungePlugins' has been removed due to only containing throws"; # Added 2025-09-25
