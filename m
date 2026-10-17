From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] lexicon: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:17 +0000
Message-ID: <575218.patch.21c810167854@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/21c81016785446707bdbd5275c62dbccb8962854
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lexicon/package.nix | 1 +
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/le/lexicon/package.nix

diff --git a/pkgs/by-name/le/lexicon/package.nix b/pkgs/by-name/le/lexicon/package.nix
new file mode 100644
index 000000000000..ae8cbeca60b6
--- /dev/null
+++ b/pkgs/by-name/le/lexicon/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.dns-lexicon
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de6494d3eebc..ceb8b7f33dc2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1457,8 +1457,6 @@ with pkgs;
 
   klipper-genconf = callPackage ../servers/klipper/klipper-genconf.nix { };
 
-  lexicon = with python3Packages; toPythonApplication dns-lexicon;
-
   # Less secure variant of lowdown for use inside Nix builds.
   lowdown-unsandboxed = lowdown.override {
     enableDarwinSandbox = false;
