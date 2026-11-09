From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sysusers: create tmpfiles rules only for users with `createHome = true`
Date: Mon, 09 Nov 2026 20:42:21 +0000
Message-ID: <585681.patch.ebe88e725477@nixpkgs.nixlore.dev>
In-Reply-To: <585681@nixpkgs.nixlore.dev>
References: <585681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585681/commits/ebe88e725477ee33552dcbfd452486d2d115e4e4
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same behavior as what the other two strategies for
user/group creation in nixpkgs have (`update-users-groups.pl` and
`userborn`).
---
 nixos/modules/system/boot/systemd/sysusers.nix | 2 +-
 nixos/tests/systemd-sysusers-immutable.nix     | 2 ++
 nixos/tests/systemd-sysusers-mutable.nix       | 2 ++
 3 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/sysusers.nix b/nixos/modules/system/boot/systemd/sysusers.nix
index b3b6306eea82..17db5729e7a2 100644
--- a/nixos/modules/system/boot/systemd/sysusers.nix
+++ b/nixos/modules/system/boot/systemd/sysusers.nix
@@ -125,7 +125,7 @@ in
             group = opts.group;
           };
         }
-      ) (lib.filterAttrs (_username: opts: opts.home != "/var/empty") systemUsers);
+      ) (lib.filterAttrs (_username: opts: opts.createHome && opts.home != "/var/empty") systemUsers);
 
       # Create uid/gid marker files for those without an explicit id
       tmpfiles.settings.nixos-uid = lib.mapAttrs' (
diff --git a/nixos/tests/systemd-sysusers-immutable.nix b/nixos/tests/systemd-sysusers-immutable.nix
index 1011e766552d..0e5b1e6d28f6 100644
--- a/nixos/tests/systemd-sysusers-immutable.nix
+++ b/nixos/tests/systemd-sysusers-immutable.nix
@@ -25,6 +25,7 @@ in
       isSystemUser = true;
       group = "wheel";
       home = "/sysuser";
+      createHome = true;
       initialHashedPassword = sysuserPassword;
     };
 
@@ -33,6 +34,7 @@ in
         isSystemUser = true;
         group = "wheel";
         home = "/new-sysuser";
+        createHome = true;
         initialPassword = newSysuserPassword;
       };
     };
diff --git a/nixos/tests/systemd-sysusers-mutable.nix b/nixos/tests/systemd-sysusers-mutable.nix
index 6fa96b890390..bbd1dc06612f 100644
--- a/nixos/tests/systemd-sysusers-mutable.nix
+++ b/nixos/tests/systemd-sysusers-mutable.nix
@@ -29,6 +29,7 @@ in
         isSystemUser = true;
         group = "wheel";
         home = "/sysuser";
+        createHome = true;
         initialPassword = sysuserPassword;
       };
 
@@ -37,6 +38,7 @@ in
           isSystemUser = true;
           group = "wheel";
           home = "/new-sysuser";
+          createHome = true;
           initialHashedPassword = newSysuserPassword;
         };
       };
