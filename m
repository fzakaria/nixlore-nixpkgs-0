From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duplicati: remove WindowsDesktop dependency
Date: Wed, 28 Oct 2026 16:07:08 +0000
Message-ID: <580109.patch.53468771abc6@nixpkgs.nixlore.dev>
In-Reply-To: <580109@nixpkgs.nixlore.dev>
References: <580109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580109/commits/53468771abc6b14a7b69c4ca84ce323ae0916aed
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b15c34ba6b452dd4d42767e804eedeec449b596b)
---
 pkgs/by-name/du/duplicati/deps.json   | 50 ---------------------------
 pkgs/by-name/du/duplicati/package.nix |  2 +-
 2 files changed, 1 insertion(+), 51 deletions(-)

diff --git a/pkgs/by-name/du/duplicati/deps.json b/pkgs/by-name/du/duplicati/deps.json
index 72e5400097aa..d66dbfb05b52 100644
--- a/pkgs/by-name/du/duplicati/deps.json
+++ b/pkgs/by-name/du/duplicati/deps.json
@@ -1094,11 +1094,6 @@
     "version": "10.0.0",
     "hash": "sha256-pN3tld926Fp0n5ZNjjzIJviUQrynlOAB0vhc1aoso6E="
   },
-  {
-    "pname": "System.DirectoryServices",
-    "version": "9.0.7",
-    "hash": "sha256-xp5ldf1KFEytrvlGKbk3Oe39I1y/nJJdF0dv9tj/iKU="
-  },
   {
     "pname": "System.Drawing.Common",
     "version": "10.0.0",
@@ -1229,66 +1224,21 @@
     "version": "2.14.3623",
     "hash": "sha256-Rv5/hVXKrSOOCn9aHbaH6TmB9H2Xvq1kyJv5sQRygRo="
   },
-  {
-    "pname": "Vanara.Core",
-    "version": "4.1.2",
-    "hash": "sha256-nZQ2GV1Uv1hpmjj5MBOhz0A+RULCHyns1xiXaMy2UsY="
-  },
   {
     "pname": "Vanara.Core",
     "version": "5.0.0",
     "hash": "sha256-jv9TBQ8KkkrLWPC2F6XwBdrLj5bN1rovLFoIORFAUew="
   },
-  {
-    "pname": "Vanara.PInvoke.Cryptography",
-    "version": "5.0.0",
-    "hash": "sha256-lwRGaswib9H6sw6vmF0GEaDl3KqrcikVisjzYvNwbuU="
-  },
-  {
-    "pname": "Vanara.PInvoke.Gdi32",
-    "version": "5.0.0",
-    "hash": "sha256-iewIEufCyCBKWx4Lpj2m7HwQgOYwP2ZEdt/wtRw4KBM="
-  },
   {
     "pname": "Vanara.PInvoke.Kernel32",
     "version": "5.0.0",
     "hash": "sha256-sF4VLD+XvzIpjP5S1GG92SQRzfH20Lum2ljmqQkZWQ4="
   },
-  {
-    "pname": "Vanara.PInvoke.NTDSApi",
-    "version": "5.0.0",
-    "hash": "sha256-wB73Dt7fQ1z89jLZ93PP6khwWQYSlPKRN2G8DIQO+sc="
-  },
-  {
-    "pname": "Vanara.PInvoke.Security",
-    "version": "5.0.0",
-    "hash": "sha256-tkQy3OZ+IW8Qoq1aLbTWFjTts6ZV0sjngtnbBR/6jz0="
-  },
-  {
-    "pname": "Vanara.PInvoke.Shared",
-    "version": "4.1.2",
-    "hash": "sha256-kmcBNcn98sfWtmLrFcuxiyxa6BJLacl5uNHaRBGmc8k="
-  },
   {
     "pname": "Vanara.PInvoke.Shared",
     "version": "5.0.0",
     "hash": "sha256-GmYvYTQspfDPtJOG8d4M6Hy2vHtCc10pVXraSsmy26s="
   },
-  {
-    "pname": "Vanara.PInvoke.User32",
-    "version": "5.0.0",
-    "hash": "sha256-HTj/KpzsppERmSewriiSmGPnZXdpOIAcYC6buPTLyyo="
-  },
-  {
-    "pname": "Vanara.PInvoke.VssApi",
-    "version": "5.0.0",
-    "hash": "sha256-L4xkuHHKP8FPkLs+F00via2mBYHGcqzNG9rpS0VDsk0="
-  },
-  {
-    "pname": "Vanara.Security",
-    "version": "5.0.0",
-    "hash": "sha256-Zd3s9PVMFOo3QKBWiS1RbrcaNNJEY23wBIndYbXTTyQ="
-  },
   {
     "pname": "VaultSharp",
     "version": "1.17.5.1",
diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
index 04a6d33e7e31..8c387788d84e 100644
--- a/pkgs/by-name/du/duplicati/package.nix
+++ b/pkgs/by-name/du/duplicati/package.nix
@@ -111,7 +111,7 @@ buildDotnetModule rec {
   ];
 
   postPatch = ''
-    sed -i '/Duplicati.ShellExtension.csproj/d' Duplicati.slnx
+    sed -i '/\(Duplicati.ShellExtension\|Duplicati.Library.WindowsModules\|Duplicati.WindowsModulesLoader\).csproj/d' Duplicati.slnx
 
     rm -rf Duplicati/Server/webroot/ngclient
     ln -s ${ngclient}/browser Duplicati/Server/webroot/ngclient
