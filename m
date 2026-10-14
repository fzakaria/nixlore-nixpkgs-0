From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-gsettings-overrides: enable strictDeps and structuredAttrs
Date: Wed, 14 Oct 2026 17:22:27 +0000
Message-ID: <574072.patch.24ee4f1932cf@nixpkgs.nixlore.dev>
In-Reply-To: <574072@nixpkgs.nixlore.dev>
References: <574072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574072/commits/24ee4f1932cf7be4e7e43a0050ce2708b7eea275
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-gsettings-overrides/package.nix  | 40 +++++++++++--------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-gsettings-overrides/package.nix b/pkgs/by-name/gn/gnome-gsettings-overrides/package.nix
index 3b64fc498ab1..ad8dc4d1606c 100644
--- a/pkgs/by-name/gn/gnome-gsettings-overrides/package.nix
+++ b/pkgs/by-name/gn/gnome-gsettings-overrides/package.nix
@@ -42,20 +42,26 @@ let
 
 in
 
-runCommand "gnome-gsettings-overrides" { preferLocalBuild = true; } ''
-  data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
-  schema_dir="$data_dir/glib-2.0/schemas"
-  mkdir -p "$schema_dir"
-
-  ${concatMapStringsSep "\n" (
-    pkg:
-    "cp -rf \"${glib.getSchemaPath pkg}\"/*.xml \"${glib.getSchemaPath pkg}\"/*.gschema.override \"$schema_dir\""
-  ) gsettingsOverridePackages}
-
-  chmod -R a+w "$data_dir"
-  cat - > "$schema_dir/zz-nixos-defaults.gschema.override" <<- EOF
-  ${gsettingsOverrides}
-  EOF
-
-  ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
-''
+runCommand "gnome-gsettings-overrides"
+  {
+    preferLocalBuild = true;
+    __structuredAttrs = true;
+    strictDeps = true;
+  }
+  ''
+    data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
+    schema_dir="$data_dir/glib-2.0/schemas"
+    mkdir -p "$schema_dir"
+
+    ${concatMapStringsSep "\n" (
+      pkg:
+      "cp -rf \"${glib.getSchemaPath pkg}\"/*.xml \"${glib.getSchemaPath pkg}\"/*.gschema.override \"$schema_dir\""
+    ) gsettingsOverridePackages}
+
+    chmod -R a+w "$data_dir"
+    cat - > "$schema_dir/zz-nixos-defaults.gschema.override" <<- EOF
+    ${gsettingsOverrides}
+    EOF
+
+    ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
+  ''
