From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-welcome: fix references to wallpapers
Date: Tue, 18 Nov 2025 23:42:51 +0000
Message-ID: <463036.patch.e24ac02b1c6a@nixpkgs.nixlore.dev>
In-Reply-To: <463036@nixpkgs.nixlore.dev>
References: <463036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463036/commits/e24ac02b1c6a39e7b5a9911ca399e0f495820c4f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/plasma-welcome/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/plasma/plasma-welcome/default.nix b/pkgs/kde/plasma/plasma-welcome/default.nix
index 3786b3d0c89a..b28162478ad3 100644
--- a/pkgs/kde/plasma/plasma-welcome/default.nix
+++ b/pkgs/kde/plasma/plasma-welcome/default.nix
@@ -1,10 +1,16 @@
 {
   mkKdeDerivation,
+  breeze,
   qtsvg,
 }:
 mkKdeDerivation {
   pname = "plasma-welcome";
 
+  postPatch = ''
+    substituteInPlace src/qml/mock/Mock{Activities,Card,Overview}.qml \
+      --replace-fail 'file:" + Private.App.installPrefix + "/share/wallpapers/Next/contents/images' "file://${breeze}/share/wallpapers/Next/contents/images"
+  '';
+
   extraBuildInputs = [ qtsvg ];
   meta.mainProgram = "plasma-welcome";
 }
