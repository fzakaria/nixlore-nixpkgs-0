From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauon: install AppStream metainfo file
Date: Thu, 26 Nov 2026 17:25:28 +0000
Message-ID: <593731.patch.5e7ffd4e8c0d@nixpkgs.nixlore.dev>
In-Reply-To: <593731@nixpkgs.nixlore.dev>
References: <593731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593731/commits/5e7ffd4e8c0dfc045d6459e8f90437d423e8d646
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per #574149.

(cherry picked from commit 6cc121d056ff154eb60ba6947736397f1ecc747c)
---
 pkgs/by-name/ta/tauon/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index 380dc53fa6ad..55248b5696d8 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -169,10 +169,19 @@ python3Packages.buildPythonApplication {
 
   postInstall = ''
     mv $out/bin/tauonmb $out/bin/tauon
+
     mkdir -p $out/share/applications
     install -Dm755 extra/tauonmb.desktop $out/share/applications/tauonmb.desktop
+
+    mkdir -p $out/share/metainfo
+    install -Dm644 extra/com.github.taiko2k.tauonmb.metainfo.xml -t $out/share/metainfo
+    # desktop-id launchable tag must match the desktop file path in share/applications.
+    # https://www.freedesktop.org/software/appstream/docs/chap-Metadata.html#tag-launchable
+    substituteInPlace $out/share/metainfo/com.github.taiko2k.tauonmb.metainfo.xml --replace-fail com.github.taiko2k.tauonmb.desktop tauonmb.desktop
+
     mkdir -p $out/share/icons/hicolor/scalable/apps
     install -Dm644 extra/tauonmb{,-symbolic}.svg $out/share/icons/hicolor/scalable/apps
+
     ln -s ${lib.getExe lrclib-solver} $out/${python3Packages.python.sitePackages}/tauon/lrclib-solver
   '';
 
