From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discordo: move to by-name
Date: Tue, 22 Jul 2025 16:41:36 +0000
Message-ID: <427505.patch.14a9293dbcf9@nixpkgs.nixlore.dev>
In-Reply-To: <427505@nixpkgs.nixlore.dev>
References: <427505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427505/commits/14a9293dbcf9aca0a4340ed28eb9d9e322d3fe18
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/discordo/default.nix           | 55 -------------------
 pkgs/by-name/di/discordo/package.nix          | 54 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/networking/discordo/default.nix
 create mode 100644 pkgs/by-name/di/discordo/package.nix

diff --git a/pkgs/applications/networking/discordo/default.nix b/pkgs/applications/networking/discordo/default.nix
deleted file mode 100644
index 0c1579a5f343..000000000000
--- a/pkgs/applications/networking/discordo/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
-  makeWrapper,
-  xsel,
-  wl-clipboard,
-}:
-
-buildGoModule rec {
-  pname = "discordo";
-  version = "0-unstable-2025-06-26";
-
-  src = fetchFromGitHub {
-    owner = "ayn2op";
-    repo = pname;
-    rev = "d701e7d15ba07457aa41ab1d1d02ce2c565c7736";
-    hash = "sha256-E8Et8w8ebDjNKPnPIFHC+Ut2IfOCnNJKRwVFUVNf7+8=";
-  };
-
-  vendorHash = "sha256-X1/NjLI16U9+UyXMDmogRfIvuYNmWgIJ40uYo7VeTP0=";
-
-  env.CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  # Clipboard support on X11 and Wayland
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    wrapProgram $out/bin/discordo \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          xsel
-          wl-clipboard
-        ]
-      }
-  '';
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
-
-  meta = with lib; {
-    description = "Lightweight, secure, and feature-rich Discord terminal client";
-    homepage = "https://github.com/ayn2op/discordo";
-    license = licenses.mit;
-    maintainers = [ maintainers.arian-d ];
-    mainProgram = "discordo";
-  };
-}
diff --git a/pkgs/by-name/di/discordo/package.nix b/pkgs/by-name/di/discordo/package.nix
new file mode 100644
index 000000000000..93825a8dcb6f
--- /dev/null
+++ b/pkgs/by-name/di/discordo/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  makeWrapper,
+  xsel,
+  wl-clipboard,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "discordo";
+  version = "0-unstable-2025-06-26";
+
+  src = fetchFromGitHub {
+    owner = "ayn2op";
+    repo = "discordo";
+    rev = "d701e7d15ba07457aa41ab1d1d02ce2c565c7736";
+    hash = "sha256-E8Et8w8ebDjNKPnPIFHC+Ut2IfOCnNJKRwVFUVNf7+8=";
+  };
+
+  vendorHash = "sha256-X1/NjLI16U9+UyXMDmogRfIvuYNmWgIJ40uYo7VeTP0=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+  ];
+
+  # Clipboard support on X11 and Wayland
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/discordo \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          xsel
+          wl-clipboard
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Lightweight, secure, and feature-rich Discord terminal client";
+    homepage = "https://github.com/ayn2op/discordo";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arian-d ];
+    mainProgram = "discordo";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdbc642c239a..7e0fbd5d9a1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16430,8 +16430,6 @@ with pkgs;
     qt6Packages.callPackage ../applications/networking/instant-messengers/discord-screenaudio
       { };
 
-  discordo = callPackage ../applications/networking/discordo/default.nix { };
-
   tomb = callPackage ../by-name/to/tomb/package.nix {
     pinentry = pinentry-curses;
   };
