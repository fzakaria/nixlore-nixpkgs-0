From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] autoflake: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:46 +0000
Message-ID: <575218.patch.76998263daac@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/76998263daac0dbd3faa8a7be59b548f63c73d15
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autoflake/package.nix | 1 +
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/au/autoflake/package.nix

diff --git a/pkgs/by-name/au/autoflake/package.nix b/pkgs/by-name/au/autoflake/package.nix
new file mode 100644
index 000000000000..8998de75cc38
--- /dev/null
+++ b/pkgs/by-name/au/autoflake/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.autoflake
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index adfcd5e56f23..675e4e5d2ca7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1195,8 +1195,6 @@ with pkgs;
 
   authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
 
-  autoflake = with python3.pkgs; toPythonApplication autoflake;
-
   azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;
 
   azure-sdk-for-cpp = recurseIntoAttrs (callPackage ../development/libraries/azure-sdk-for-cpp { });
