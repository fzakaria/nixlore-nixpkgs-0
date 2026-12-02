From: "Zachary Arnaise" <121795280+zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wluma: 4.11.1 -> 5.0.4
Date: Wed, 02 Dec 2026 09:13:13 +0000
Message-ID: <596513.patch.e5aca85b736e@nixpkgs.nixlore.dev>
In-Reply-To: <596513@nixpkgs.nixlore.dev>
References: <596513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596513/commits/e5aca85b736e63574894ca4ba3b2d6a62d6f59b5
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wluma/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wl/wluma/package.nix b/pkgs/by-name/wl/wluma/package.nix
index 5eccc37b687c..659cd3067ba4 100644
--- a/pkgs/by-name/wl/wluma/package.nix
+++ b/pkgs/by-name/wl/wluma/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   makeWrapper,
   rustPlatform,
-  marked-man,
   coreutils,
   vulkan-loader,
   wayland,
@@ -11,18 +10,19 @@
   udev,
   libv4l,
   dbus,
+  pipewire,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wluma";
-  version = "4.11.1";
+  version = "5.0.4";
 
   src = fetchFromGitHub {
     owner = "max-baz";
     repo = "wluma";
     tag = finalAttrs.version;
-    hash = "sha256-va+y/dwJ4vTyuqn4VwVXQo8F2qWJPq6F6e9/7V4qDQQ=";
+    hash = "sha256-74DUlFkLK4RncESgKTmUfLH6aZPnDPzrISpJ8OKc0sg=";
   };
 
   postPatch = ''
@@ -34,13 +34,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       'ExecStart=/usr/bin/wluma' 'ExecStart=${placeholder "out"}/bin/wluma'
   '';
 
-  cargoHash = "sha256-qL+OnnPlQoGj7gvpYegjwN42skKUsbg+FV3cnTBwNpo=";
+  cargoHash = "sha256-SQwtziGI8/RLynrj6dqTsqqmBlYFU/wfnBfrkyiYK0k=";
 
   nativeBuildInputs = [
     makeWrapper
     pkg-config
     rustPlatform.bindgenHook
-    marked-man
   ];
 
   buildInputs = [
@@ -48,6 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libv4l
     vulkan-loader
     dbus
+    pipewire
   ];
 
   postInstall = ''
