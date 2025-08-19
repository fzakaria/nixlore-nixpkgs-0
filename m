From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimageTools.defaultFhsEnvArgs: move libsecret to targetPkgs The bitwarden appimage is x86_64 only and does not need i686 libsecret, which currently also fails to build
Date: Tue, 19 Aug 2025 17:08:22 +0000
Message-ID: <435048.patch.436ea5074297@nixpkgs.nixlore.dev>
In-Reply-To: <435048@nixpkgs.nixlore.dev>
References: <435048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435048/commits/436ea5074297021641f69040cdaa5a51aca636d8
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 1235c039377d..de2b46050b72 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -128,6 +128,10 @@ rec {
         krb5
         gsettings-desktop-schemas
         hicolor-icon-theme # dont show a gtk warning about hicolor not being installed
+
+        # libraries not on the upstream include list, but nevertheless expected
+        # by at least one appimage
+        libsecret # For bitwarden, appimage is x86_64 only
       ];
 
     # list of libraries expected in an appimage environment:
@@ -244,8 +248,6 @@ rec {
         at-spi2-core
         pciutils # for FreeCAD
         pipewire # immersed-vr wayland support
-
-        libsecret # For bitwarden
         libmpg123 # Slippi launcher
         brotli # TwitchDropsMiner
       ];
