From: "Max Hille" <mh@lambdasoup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/93] nixos/qt: link share/color-schemes into profiles
Date: Thu, 26 Nov 2026 10:36:28 +0000
Message-ID: <593545.patch.7649ce85883c@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/7649ce85883c5a047a50a941399b826063611d57
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt applications using the KDE platform theme resolve the color scheme
named in `kdeglobals` via `QStandardPaths::locate(GenericDataLocation,
"color-schemes/<name>.colors")`. Since the default `environment.pathsToLink`
does not include `/share/color-schemes`, the `*.colors` files shipped by
e.g. `kdePackages.breeze` are not linked into the per-user and system
profiles, and plasma-integration falls back to BreezeLight:

    Could not find color scheme "BreezeDark" falling back to BreezeLight

KColorSchemeModel, which lists available color schemes in KDE
applications, uses the same lookup and finds none.

Link the directory when `qt.enable` is set.

Assisted-by: pi coding agent (Mistral API, zai-glm-5-3)
---
 nixos/modules/config/qt.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index 04aec113e2bb..512bd6c5e70a 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -199,6 +199,14 @@ in
       QT_STYLE_OVERRIDE = lib.mkIf (cfg.style != null) cfg.style;
     };
 
+    # Link color scheme files into the profiles so they are locatable via
+    # `QStandardPaths::locate(GenericDataLocation, "color-schemes")`.
+    # Used by e.g. plasma-integration (the platform theme set by
+    # `platformTheme = "kde"`) to resolve the scheme named in `kdeglobals`
+    # — falling back to BreezeLight with a warning otherwise — and by
+    # KColorSchemeModel to list available schemes in KDE applications.
+    environment.pathsToLink = [ "/share/color-schemes" ];
+
     environment.profileRelativeSessionVariables =
       let
         qtVersions = with pkgs; [
