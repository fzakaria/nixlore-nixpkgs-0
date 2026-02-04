From: "Letgamer" <alexstephan005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: fix wordlists not available in file picker
Date: Wed, 04 Feb 2026 17:44:18 +0000
Message-ID: <486993.patch.c733fb1665ed@nixpkgs.nixlore.dev>
In-Reply-To: <486993@nixpkgs.nixlore.dev>
References: <486993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486993/commits/c733fb1665edf2266e0d36be25266ac55e4b23eb
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burpsuite/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index 87c5dec4e0af..33782caf8a64 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -85,6 +85,16 @@ buildFHSEnv {
       libxrandr
     ];
 
+  extraBuildCommands = ''
+    mkdir -p $out/usr/share/wordlists
+    mkdir -p $out/usr/share/seclists
+  '';
+
+  extraBwrapArgs = [
+    "--ro-bind-try /usr/share/wordlists /usr/share/wordlists"
+    "--ro-bind-try /usr/share/seclists /usr/share/seclists"
+  ];
+
   extraInstallCommands = ''
     mkdir -p "$out/share/pixmaps"
     ${lib.getBin unzip}/bin/unzip -p ${src} resources/Media/icon64${product.productName}.png > "$out/share/pixmaps/burpsuite.png"
