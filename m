From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gobject-introspection: don't abort builds when g-ir-scanner is absent
Date: Thu, 03 Sep 2026 19:02:38 +0000
Message-ID: <559620.patch.44881c9e0f43@nixpkgs.nixlore.dev>
In-Reply-To: <559620@nixpkgs.nixlore.dev>
References: <559620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559620/commits/44881c9e0f43443ce5d531abd2cb62b4e6274b69
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling, the wrapper appends override-pkg-config-gir-variables
to preConfigureHooks. That function assigns from `$(type -p g-ir-scanner)`
without a fallback.

The hook is sourced by any package that gets gobject-introspection
propagated to it, anything depending on pygobject3, but in
that case gobject-introspection arrives in the buildInputs offset, so its
`$dev/bin` is never added to PATH.

Because the failing command is an assignment, bash prints nothing. The
entire build log ends with no error just:

    Running phase: updateAutotoolsGnuConfigScriptsPhase
    Running phase: configurePhase

The hook became visible when  ("python3Packages.dbus-python: Re-enable
tests", #540549) added pygobject3 to dbus-python's checkInputs. Since
then every cross build of dbus-python fails:

    nix-build -A pkgsCross.aarch64-multiplatform.buildPackages.python3Packages.dbus-python

Guard the three lookups with `|| true`. The variables are exported either
way, and an empty value is what pkg-config would have produced before the
override existed.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 .../libraries/gobject-introspection/wrapper.nix          | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
index 0327e2ee36f8..92c47201c1c6 100644
--- a/pkgs/development/libraries/gobject-introspection/wrapper.nix
+++ b/pkgs/development/libraries/gobject-introspection/wrapper.nix
@@ -80,9 +80,12 @@ then
     + ''
       cat >> $dev/nix-support/setup-hook <<-'EOF'
         override-pkg-config-gir-variables() {
-          PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_G_IR_SCANNER="$(type -p g-ir-scanner)"
-          PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_G_IR_COMPILER="$(type -p g-ir-compiler)"
-          PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_G_IR_GENERATE="$(type -p g-ir-generate)"
+          # `|| true` because this hook also reaches packages that never put
+          # gobject-introspection on PATH, it is propagated to anything
+          # depending on e.g. pygobject3.
+          PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_G_IR_SCANNER="$(type -p g-ir-scanner || true)"
+          PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_G_IR_COMPILER="$(type -p g-ir-compiler || true)"
+          PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_G_IR_GENERATE="$(type -p g-ir-generate || true)"
           export PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_G_IR_SCANNER
           export PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_G_IR_COMPILER
           export PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_G_IR_GENERATE
