From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enpass-mac: 6.11.20.2229 -> 6.12.7.2787
Date: Sun, 01 Nov 2026 11:05:33 +0000
Message-ID: <581708.patch.f2b01ca79071@nixpkgs.nixlore.dev>
In-Reply-To: <581708@nixpkgs.nixlore.dev>
References: <581708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581708/commits/f2b01ca79071563ee43d3c9d1e138ebba0ea1765
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enpass-mac/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/enpass-mac/package.nix b/pkgs/by-name/en/enpass-mac/package.nix
index 34e3cfcdb9e9..47988562deb4 100644
--- a/pkgs/by-name/en/enpass-mac/package.nix
+++ b/pkgs/by-name/en/enpass-mac/package.nix
@@ -17,11 +17,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "enpass-mac";
-  version = "6.11.20.2229";
+  version = "6.12.7.2787";
 
   src = fetchurl {
     url = "https://dl.enpass.io/stable/mac/package/${finalAttrs.version}/Enpass.pkg";
-    hash = "sha256-o4IHDeuoOtZ6gvvfxrPFXCou0nkLOpcMnip/+f6eVkU=";
+    hash = "sha256-99U/7FgmK7aHSbKniktg8SXnL7pvX/Qzzo2iAOvq1A8=";
   };
 
   dontPatch = true;
@@ -64,8 +64,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       common-updater-scripts
     ];
     text = ''
+      userAgent="Mozilla/5.0 (X11; Linux x86_64; rv:140.0) Gecko/20100101 Firefox/140.0"
       url="https://www.enpass.io/download/macos/website/stable"
-      version=$(curl -Ls -o /dev/null -w "%{url_effective}" "$url" | awk -F'/' '{print $7}')
+      version=$(curl -Lsf --user-agent "$userAgent" -o /dev/null -w "%{url_effective}" "$url" | awk -F'/' '{print $7}')
       update-source-version enpass-mac "$version"
     '';
   });
