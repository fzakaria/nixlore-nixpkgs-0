From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql.withPackages: only wrap postgres when extensions need it
Date: Thu, 29 Oct 2026 09:28:49 +0000
Message-ID: <580435.patch.313f00479c0e@nixpkgs.nixlore.dev>
In-Reply-To: <580435@nixpkgs.nixlore.dev>
References: <580435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580435/commits/313f00479c0eb9616d8f23e024d86f49a34c83e8
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper was applied unconditionally, but only plperl, plpython3,
pltcl and plr set wrapperArgs. Without them the environment is now a
plain symlink buildEnv, with no C wrapper to compile. postgres still
resolves its share and lib directories relative to the symlink
(relative-to-symlinks patch), so it finds the environment's extensions.
---
 pkgs/servers/sql/postgresql/wrapper.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
index dbdfb136a2b5..212b2ec2d200 100644
--- a/pkgs/servers/sql/postgresql/wrapper.nix
+++ b/pkgs/servers/sql/postgresql/wrapper.nix
@@ -8,6 +8,7 @@
 f:
 let
   installedExtensions = f postgresql.pkgs;
+  args = lib.concatMap (ext: ext.wrapperArgs or [ ]) installedExtensions;
   recurse = import ./wrapper.nix {
     # explicitly listed in case they were overridden
     inherit
@@ -39,16 +40,13 @@ buildEnv (finalAttrs: {
 
   derivationArgs = {
     strictDeps = true;
-    nativeBuildInputs = [ makeBinaryWrapper ];
+    nativeBuildInputs = lib.optional (args != [ ]) makeBinaryWrapper;
   };
 
-  postBuild =
-    let
-      args = lib.concatMap (ext: ext.wrapperArgs or [ ]) installedExtensions;
-    in
-    ''
-      wrapProgram "$out/bin/postgres" ${lib.concatStringsSep " " args}
-    '';
+  # only wrap when an extension needs it; otherwise the env is plain symlinks
+  postBuild = lib.optionalString (args != [ ]) ''
+    wrapProgram "$out/bin/postgres" ${lib.concatStringsSep " " args}
+  '';
 
   passthru = {
     inherit installedExtensions;
