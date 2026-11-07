From: "Sergio Idarraga Aguirre" <sergioidarraga2110@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jaspr_cli: fix build with structured attrs enabled
Date: Sat, 07 Nov 2026 05:00:05 +0000
Message-ID: <584276.patch.3cec93c9a51a@nixpkgs.nixlore.dev>
In-Reply-To: <584276@nixpkgs.nixlore.dev>
References: <584276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584276/commits/3cec93c9a51afe8726650d41939a65995892ed71
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__structuredAttrs = true` makes Nix inline `passAsFile` values into the
attribute value instead of exporting a `$pubspecLockFilePath` variable that
points at a file, so the

    ln -sf "$pubspecLockFilePath" pubspec.lock

line that `buildDartApplication` prepends to `preConfigure` ran with an
empty argument and the build failed with

    ln: failed to create symbolic link 'pubspec.lock' -> '': No such file or directory

Dropping `__structuredAttrs` fixes the build, but nixpkgs-vet rejects that
regression (NPV-167), so keep the attribute and point `pubspecLockFilePath`
at the lockfile imported above instead. The `dart-*-hook.sh` hooks keep
working unchanged: plain string and list attributes (`dartEntryPoints`,
`packageConfig`, `dartCompileFlags`, `sdkSetupScript`, ...) are still
exported by stdenv with structured attrs enabled. Only `passAsFile`
variables lose their `*Path` companion.
---
 pkgs/by-name/ja/jaspr_cli/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
index 6074c540bfe9..87f603daf81c 100644
--- a/pkgs/by-name/ja/jaspr_cli/package.nix
+++ b/pkgs/by-name/ja/jaspr_cli/package.nix
@@ -39,6 +39,15 @@ buildDartApplication (finalAttrs: {
 
   doInstallCheck = true;
 
+  # `buildDartApplication` symlinks `$pubspecLockFilePath` to `pubspec.lock`,
+  # but that variable comes from `passAsFile`, whose value is inlined into the
+  # attribute instead of being written to a file when `__structuredAttrs` is
+  # enabled. Point it at the lockfile imported above, which is the same data
+  # the builder would have serialised.
+  preConfigure = ''
+    export pubspecLockFilePath=${./pubspec.lock.json}
+  '';
+
   # Remove the resolution: workspace section.
   # Workspace dependencies break the Nix build which expects
   # all dependencies to be resolved via the lockfile.
