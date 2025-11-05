From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretrack: fix build
Date: Wed, 05 Nov 2025 03:52:32 +0000
Message-ID: <458713.patch.1dd714f74580@nixpkgs.nixlore.dev>
In-Reply-To: <458713@nixpkgs.nixlore.dev>
References: <458713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458713/commits/1dd714f74580f0cc02e54657012a336005397c20
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretrack/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libretrack/package.nix b/pkgs/by-name/li/libretrack/package.nix
index ceda0fb98977..22e4c7198518 100644
--- a/pkgs/by-name/li/libretrack/package.nix
+++ b/pkgs/by-name/li/libretrack/package.nix
@@ -31,6 +31,9 @@ flutter329.buildFlutterApplication rec {
     libappindicator
   ];
 
+  # https://github.com/juliansteenbakker/flutter_secure_storage/issues/965
+  CXXFLAGS = [ "-Wno-deprecated-literal-operator" ];
+
   postInstall = ''
     substituteInPlace snap/gui/org.proninyaroslav.libretrack.desktop \
       --replace-fail 'Icon=''${SNAP}/meta/gui/libretrack.png' 'Icon=libretrack' \
