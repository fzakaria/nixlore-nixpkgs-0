From: "state plumber" <273540141+state-plumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meta: compare allowed and blocked licenses as strings
Date: Mon, 22 Jun 2026 11:46:00 +0000
Message-ID: <534226.patch.3345c6a032dd@nixpkgs.nixlore.dev>
In-Reply-To: <534226@nixpkgs.nixlore.dev>
References: <534226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534226/commits/3345c6a032dd5f8b462168ec479db2141f872ef2
X-GitHub-Login: state-plumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduce the "allowlistedLicenses" and "blocklistedLicenses" config
options to lists of string identifiers and compare with package
licenses using the same reduction.

This allows these options to be used without pre-importing Nixpkgs
to get a license definition. It also makes it simpler to define
policy for licenses that are not defined within Nixpkgs.
---
 doc/using/configuration.chapter.md | 10 ++++++++++
 pkgs/stdenv/generic/check-meta.nix | 10 ++++++----
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 98f5d76250d9..d2e1726f8c1d 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -150,6 +150,16 @@ There are several ways to tweak how Nix handles a package which has been marked
     }
     ```
 
+    License exceptions can also be specified by their SPDX identifiers:
+
+    ```nix
+    {
+      allowlistedLicenses = [
+        "CC-BY-NC-ND-3.0-IGO"
+      ];
+    }
+    ```
+
     Note that `allowlistedLicenses` only applies to unfree licenses unless `allowUnfree` is enabled. It is not a generic allowlist for all types of licenses. `blocklistedLicenses` applies to all licenses.
 
 A complete list of licenses can be found in the file [`nixpkgs/lib/licenses/licenses.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses/licenses.nix) of the nixpkgs tree.
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 780e98ed3adc..710eb4942141 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -67,8 +67,10 @@ let
     in
     if envVar != "" then envVar != "0" else config.allowNonSource or true;
 
-  allowlist = config.allowlistedLicenses or config.whitelistedLicenses or [ ];
-  blocklist = config.blocklistedLicenses or config.blacklistedLicenses or [ ];
+  licenseId = l: if l ? licenseType then lib.licenses.toSPDX l else l.url or l;
+
+  allowlist = map licenseId (config.allowlistedLicenses or config.whitelistedLicenses or [ ]);
+  blocklist = map licenseId (config.blocklistedLicenses or config.blacklistedLicenses or [ ]);
 
   areLicenseListsValid =
     if mutuallyExclusive allowlist blocklist then
@@ -86,11 +88,11 @@ let
     attrs ? meta.license
     && (
       if isList attrs.meta.license then
-        any (l: elem l list) attrs.meta.license
+        any (l: elem (licenseId l) list) attrs.meta.license
       else if attrs.meta.license ? "licenseType" then
         containsListLicenses attrs.meta.license
       else
-        elem attrs.meta.license list
+        elem (licenseId attrs.meta.license) list
     );
 
   hasAllowlistedLicense = hasListedLicense allowlist;
