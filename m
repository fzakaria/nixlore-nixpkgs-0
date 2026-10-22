From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauon: install AppStream metainfo file
Date: Thu, 22 Oct 2026 00:31:25 +0000
Message-ID: <577138.patch.6cc121d056ff@nixpkgs.nixlore.dev>
In-Reply-To: <577138@nixpkgs.nixlore.dev>
References: <577138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577138/commits/6cc121d056ff154eb60ba6947736397f1ecc747c
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per #574149.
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
 
