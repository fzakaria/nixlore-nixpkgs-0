From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pantalaimon-headless: migrate to by-name
Date: Wed, 28 Jan 2026 16:01:07 +0000
Message-ID: <484768.patch.266f762a7687@nixpkgs.nixlore.dev>
In-Reply-To: <484768@nixpkgs.nixlore.dev>
References: <484768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484768/commits/266f762a76872c623c0f8ecf9811c7e78d10b914
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pantalaimon-headless/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                  | 4 ----
 2 files changed, 7 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/pa/pantalaimon-headless/package.nix

diff --git a/pkgs/by-name/pa/pantalaimon-headless/package.nix b/pkgs/by-name/pa/pantalaimon-headless/package.nix
new file mode 100644
index 000000000000..5a529df00df5
--- /dev/null
+++ b/pkgs/by-name/pa/pantalaimon-headless/package.nix
@@ -0,0 +1,7 @@
+{
+  pantalaimon,
+}:
+
+pantalaimon.override {
+  enableDbusUi = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c95846285c3..e55982f8f8f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11072,10 +11072,6 @@ with pkgs;
     };
   };
 
-  pantalaimon-headless = callPackage ../applications/networking/instant-messengers/pantalaimon {
-    enableDbusUi = false;
-  };
-
   parsec-bin = callPackage ../applications/misc/parsec/bin.nix { };
 
   pdfpc = callPackage ../applications/misc/pdfpc {
