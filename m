From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobject-introspection: only override gir pkg-config variables for build-time deps
Date: Sun, 30 Aug 2026 06:51:02 +0000
Message-ID: <557920.patch.21d8db02a3bb@nixpkgs.nixlore.dev>
In-Reply-To: <557920@nixpkgs.nixlore.dev>
References: <557920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557920/commits/21d8db02a3bb6b616be38910aca5d08d175e8d63
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cross wrapper's setup hook assigns from `$(type -p g-ir-scanner)`, but it is
also sourced by packages that merely get gobject-introspection propagated into
buildInputs (e.g. via pygobject3), where `$dev/bin` is not on PATH. The lookup
fails and, being an assignment, aborts the build with no output. Found
on every crossbuild of dbus-python since #540549.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/development/libraries/gobject-introspection/wrapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
index 0327e2ee36f8..8b1d16ca0d4a 100644
--- a/pkgs/development/libraries/gobject-introspection/wrapper.nix
+++ b/pkgs/development/libraries/gobject-introspection/wrapper.nix
@@ -79,6 +79,10 @@ then
     # override the variable to use the absolute path to g_ir_X in PATH which can be run
     + ''
       cat >> $dev/nix-support/setup-hook <<-'EOF'
+        # Override when gobject-introspection is a build-time dependency. Otherwise its $dev/bin
+        # is not on PATH.
+        [[ -z ''${strictDeps-} ]] || (( "$hostOffset" < 0 )) || return 0
+
         override-pkg-config-gir-variables() {
           PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_G_IR_SCANNER="$(type -p g-ir-scanner)"
           PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_G_IR_COMPILER="$(type -p g-ir-compiler)"
