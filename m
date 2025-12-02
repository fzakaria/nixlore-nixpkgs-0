From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/postgresql: remove explicit submodule options
Date: Tue, 02 Dec 2025 22:01:54 +0000
Message-ID: <467286.patch.fcdfa7b5d0bc@nixpkgs.nixlore.dev>
In-Reply-To: <467286@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286/commits/fcdfa7b5d0bc65ac086a12dd98dd7de82e2d522f
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These can be set via the freemform type anyway.
---
 .../modules/services/databases/postgresql.nix | 137 +-----------------
 1 file changed, 1 insertion(+), 136 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index b4969913d331..e046a7aa886a 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -73,9 +73,6 @@ let
 
   generateClauseSqlStatements =
     user:
-    let
-      filteredClauses = filterAttrs (name: value: value != null) user.ensureClauses;
-    in
     mapAttrsToList (
       n: v:
       let
@@ -87,7 +84,7 @@ let
         "${directive} '${v}'"
       else
         "${directive} ${builtins.toString v}"
-    ) filteredClauses;
+    ) user.ensureClauses;
 
   generateAlterRoleSQL =
     user:
@@ -475,9 +472,6 @@ in
                   }
                 '';
                 default = { };
-                defaultText = lib.literalMD ''
-                  The default, `null`, means that the user created will have the default permissions assigned by PostgreSQL. Subsequent server starts will not set or unset the clause, so imperative changes are preserved.
-                '';
                 type = types.submodule {
                   freeformType = types.attrsOf (
                     types.oneOf [
@@ -486,135 +480,6 @@ in
                       types.bool
                     ]
                   );
-
-                  options =
-                    let
-                      defaultText = lib.literalMD ''
-                        `null`: do not set. For newly created roles, use PostgreSQL's default. For existing roles, do not touch this clause.
-                      '';
-                    in
-                    {
-                      superuser = mkOption {
-                        type = types.nullOr types.bool;
-                        description = ''
-                          Grants the user, created by the ensureUser attr, superuser permissions. From the postgres docs:
-
-                          A database superuser bypasses all permission checks,
-                          except the right to log in. This is a dangerous privilege
-                          and should not be used carelessly; it is best to do most
-                          of your work as a role that is not a superuser. To create
-                          a new database superuser, use CREATE ROLE name SUPERUSER.
-                          You must do this as a role that is already a superuser.
-
-                          More information on postgres roles can be found [here](https://www.postgresql.org/docs/current/role-attributes.html)
-                        '';
-                        default = null;
-                        inherit defaultText;
-                      };
-                      createrole = mkOption {
-                        type = types.nullOr types.bool;
-                        description = ''
-                          Grants the user, created by the ensureUser attr, createrole permissions. From the postgres docs:
-
-                          A role must be explicitly given permission to create more
-                          roles (except for superusers, since those bypass all
-                          permission checks). To create such a role, use CREATE
-                          ROLE name CREATEROLE. A role with CREATEROLE privilege
-                          can alter and drop other roles, too, as well as grant or
-                          revoke membership in them. However, to create, alter,
-                          drop, or change membership of a superuser role, superuser
-                          status is required; CREATEROLE is insufficient for that.
-
-                          More information on postgres roles can be found [here](https://www.postgresql.org/docs/current/role-attributes.html)
-                        '';
-                        default = null;
-                        inherit defaultText;
-                      };
-                      createdb = mkOption {
-                        type = types.nullOr types.bool;
-                        description = ''
-                          Grants the user, created by the ensureUser attr, createdb permissions. From the postgres docs:
-
-                          A role must be explicitly given permission to create
-                          databases (except for superusers, since those bypass all
-                          permission checks). To create such a role, use CREATE
-                          ROLE name CREATEDB.
-
-                          More information on postgres roles can be found [here](https://www.postgresql.org/docs/current/role-attributes.html)
-                        '';
-                        default = null;
-                        inherit defaultText;
-                      };
-                      "inherit" = mkOption {
-                        type = types.nullOr types.bool;
-                        description = ''
-                          Grants the user created inherit permissions. From the postgres docs:
-
-                          A role is given permission to inherit the privileges of
-                          roles it is a member of, by default. However, to create a
-                          role without the permission, use CREATE ROLE name
-                          NOINHERIT.
-
-                          More information on postgres roles can be found [here](https://www.postgresql.org/docs/current/role-attributes.html)
-                        '';
-                        default = null;
-                        inherit defaultText;
-                      };
-                      login = mkOption {
-                        type = types.nullOr types.bool;
-                        description = ''
-                          Grants the user, created by the ensureUser attr, login permissions. From the postgres docs:
-
-                          Only roles that have the LOGIN attribute can be used as
-                          the initial role name for a database connection. A role
-                          with the LOGIN attribute can be considered the same as a
-                          “database user”. To create a role with login privilege,
-                          use either:
-
-                          CREATE ROLE name LOGIN; CREATE USER name;
-
-                          (CREATE USER is equivalent to CREATE ROLE except that
-                          CREATE USER includes LOGIN by default, while CREATE ROLE
-                          does not.)
-
-                          More information on postgres roles can be found [here](https://www.postgresql.org/docs/current/role-attributes.html)
-                        '';
-                        default = null;
-                        inherit defaultText;
-                      };
-                      replication = mkOption {
-                        type = types.nullOr types.bool;
-                        description = ''
-                          Grants the user, created by the ensureUser attr, replication permissions. From the postgres docs:
-
-                          A role must explicitly be given permission to initiate
-                          streaming replication (except for superusers, since those
-                          bypass all permission checks). A role used for streaming
-                          replication must have LOGIN permission as well. To create
-                          such a role, use CREATE ROLE name REPLICATION LOGIN.
-
-                          More information on postgres roles can be found [here](https://www.postgresql.org/docs/current/role-attributes.html)
-                        '';
-                        default = null;
-                        inherit defaultText;
-                      };
-                      bypassrls = mkOption {
-                        type = types.nullOr types.bool;
-                        description = ''
-                          Grants the user, created by the ensureUser attr, replication permissions. From the postgres docs:
-
-                          A role must be explicitly given permission to bypass
-                          every row-level security (RLS) policy (except for
-                          superusers, since those bypass all permission checks). To
-                          create such a role, use CREATE ROLE name BYPASSRLS as a
-                          superuser.
-
-                          More information on postgres roles can be found [here](https://www.postgresql.org/docs/current/role-attributes.html)
-                        '';
-                        default = null;
-                        inherit defaultText;
-                      };
-                    };
                 };
               };
             };
