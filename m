From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.{plperl,plpython3,plr}.withPackages: fix
Date: Wed, 08 Jul 2026 21:05:55 +0000
Message-ID: <539717.patch.7d99c6e693fc@nixpkgs.nixlore.dev>
In-Reply-To: <539717@nixpkgs.nixlore.dev>
References: <539717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539717/commits/7d99c6e693fc87d816d4cedcee820e9d5d4c3a8a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke in #533324 - `postBuild` is a regular argument for
`buildEnv`, not part of `derivationArgs`.
---
 pkgs/servers/sql/postgresql/wrapper.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
index 2f81cc546588..c2a44ca46ce0 100644
--- a/pkgs/servers/sql/postgresql/wrapper.nix
+++ b/pkgs/servers/sql/postgresql/wrapper.nix
@@ -40,15 +40,16 @@ buildEnv (finalAttrs: {
   derivationArgs = {
     strictDeps = true;
     nativeBuildInputs = [ makeBinaryWrapper ];
-    postBuild =
-      let
-        args = lib.concatMap (ext: ext.wrapperArgs or [ ]) installedExtensions;
-      in
-      ''
-        wrapProgram "$out/bin/postgres" ${lib.concatStringsSep " " args}
-      '';
   };
 
+  postBuild =
+    let
+      args = lib.concatMap (ext: ext.wrapperArgs or [ ]) installedExtensions;
+    in
+    ''
+      wrapProgram "$out/bin/postgres" ${lib.concatStringsSep " " args}
+    '';
+
   passthru = {
     inherit installedExtensions;
     inherit (postgresql)
