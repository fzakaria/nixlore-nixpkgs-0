From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildVscode: add extraWrapperArgs argument
Date: Fri, 20 Nov 2026 21:17:12 +0000
Message-ID: <591002.patch.c7523e3aba6a@nixpkgs.nixlore.dev>
In-Reply-To: <591002@nixpkgs.nixlore.dev>
References: <591002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591002/commits/c7523e3aba6ad263680d88115141ac839e7294a5
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 19918a547544..9dd22b2dfb74 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -79,6 +79,9 @@
 
   extraPostPatch ? "",
 
+  # Extra makeWrapper arguments, appended to gappsWrapperArgs (Linux only)
+  extraWrapperArgs ? [ ],
+
   # Customize FHS environment
   # Function that takes default buildFHSEnv arguments and returns modified arguments
   customizeFHSEnv ? args: args,
@@ -402,6 +405,7 @@ stdenv.mkDerivation (
         }
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}"
         --append-flags ${lib.escapeShellArg commandLineArgs}
+        ${lib.escapeShellArgs extraWrapperArgs}
       )
     '';
 
