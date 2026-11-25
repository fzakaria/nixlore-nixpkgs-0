From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsm-client: 8.2.2.0 -> 8.2.3.0
Date: Wed, 25 Nov 2026 17:32:22 +0000
Message-ID: <593175.patch.a6a844edae70@nixpkgs.nixlore.dev>
In-Reply-To: <593175@nixpkgs.nixlore.dev>
References: <593175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593175/commits/a6a844edae70f2e87add018d752768f05c231cae
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No release notes or similar are published
at the time of this writing.
Documentation links are also only available for the old version,
so this commit won't bump them to the new version
(but update links that are even older than the old version).

Note:

During testing, it showed that the new `dsmc` quits
with exit status code 12 after a successful backup.
The documentation of the old version

https://www.ibm.com/docs/en/storage-protect/8.2.2?topic=clients-client-return-codes

explains that this exit status means

> operation completed with at least one error message [...]
> severe enough to prevent
> the successful completion of the operation.

(There is no published documentation for
the new version at the time of this writing.)

The log file "dsmerror.log" showed

> ANS1579E GSKit function GSKKM_OpenKeyDb failed with 101: GSKKM_ERR_KEYDB_NOT_EXIST

As the backup itself completed successfully,
I don't consider this error a real problem.
With the old version, that error does not occur
(on my installation).

It might be an installation problem on my machine;
it might even be a problem on my server,
but it might as well be a plain bug in the new version.
Due to this, I decided to *not* include this exit code
in systemd's list of successful exit codes,
so other users are at least alerted when that happens,
and can look into the error log themselves
and possibly ignore the error or somehow act upon it.
---
 nixos/modules/services/backup/tsm.nix  | 2 +-
 pkgs/by-name/ts/tsm-client/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
index d2c9afd55f84..bd553b16ad90 100644
--- a/nixos/modules/services/backup/tsm.nix
+++ b/nixos/modules/services/backup/tsm.nix
@@ -89,7 +89,7 @@ in
       environment.HOME = "/var/lib/tsm-backup";
       serviceConfig = {
         # for exit status description see
-        # https://www.ibm.com/docs/en/storage-protect/8.2.1?topic=clients-client-return-codes
+        # https://www.ibm.com/docs/en/storage-protect/8.2.2?topic=clients-client-return-codes
         SuccessExitStatus = "4 8";
         # The `-se` option must come after the command.
         # The `-optfile` option suppresses a `dsm.opt`-not-found warning.
diff --git a/pkgs/by-name/ts/tsm-client/package.nix b/pkgs/by-name/ts/tsm-client/package.nix
index 044c04614c15..b79bfa55a63c 100644
--- a/pkgs/by-name/ts/tsm-client/package.nix
+++ b/pkgs/by-name/ts/tsm-client/package.nix
@@ -93,10 +93,10 @@ let
 
   unwrapped = stdenv.mkDerivation (finalAttrs: {
     pname = "tsm-client-unwrapped";
-    version = "8.2.2.0";
+    version = "8.2.3.0";
     src = fetchurl {
       url = mkSrcUrl finalAttrs.version;
-      hash = "sha512-nxfwYyQ3jlwZxgfiXN5APb2lr+UlJgYX5IFUZxExuZbS518qQHMWFR+4BJEgMmsdIIg2Ic9QVXA+p89z4dJspA==";
+      hash = "sha512-rNAW+rEB1zcbPLhSH/chtBgtuWOlaZFn+fdSlHwErq79Csu2FHTkSfITmqooBDicyLbttAY6enrNeIz7h6OoEw==";
     };
     inherit meta passthru;
 
