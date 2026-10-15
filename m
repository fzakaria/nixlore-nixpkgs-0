From: "jose" <jc@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librevna: fix FileChooser error
Date: Thu, 15 Oct 2026 07:54:48 +0000
Message-ID: <574337.patch.39165026fe0d@nixpkgs.nixlore.dev>
In-Reply-To: <574337@nixpkgs.nixlore.dev>
References: <574337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574337/commits/39165026fe0dce2ae3dbdbecc2c7b4a3ecfc5aa4
X-GitHub-Login: josecg23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librevna/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librevna/package.nix b/pkgs/by-name/li/librevna/package.nix
index f63b3903ac2e..c10e0dd6f1bc 100644
--- a/pkgs/by-name/li/librevna/package.nix
+++ b/pkgs/by-name/li/librevna/package.nix
@@ -6,6 +6,7 @@
   git,
   pkg-config,
   qt6,
+  wrapGAppsHook3,
   libusb1,
   udev,
 }:
@@ -40,7 +41,14 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qmake
     qt6.qtsvg
     qt6.wrapQtAppsHook
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux wrapGAppsHook3;
+
+  dontWrapGApps = true;
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   buildInputs = [
     qt6.qtbase
