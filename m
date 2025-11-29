From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresqlPackages.postgis: cannot upgrade from older versions
Date: Sat, 29 Nov 2025 18:26:17 +0000
Message-ID: <466292.c3591852742@nixpkgs.nixlore.dev>
In-Reply-To: <466292@nixpkgs.nixlore.dev>
References: <466292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466292#issuecomment-3591852742
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diogotcorreia , thank you very much for reporting.

In postgis package, we set [extension-upgrades-install to false](https://github.com/NixOS/nixpkgs/blob/e1a33b0febcaddba0425952cb99998cccdd8dcca/pkgs/servers/sql/postgresql/ext/postgis.nix#L102) which is preventing those upgrade scripts to be installed. I am not sure why this is disabled.

With this change
```diff
diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
index 2ca28f659af8..16e54ce634b2 100644
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ b/pkgs/servers/sql/postgresql/ext/postgis.nix
@@ -99,7 +99,7 @@ postgresqlBuildExtension (finalAttrs: {
       isCross = stdenv.hostPlatform.config != stdenv.buildPlatform.config;
     in
     [
-      (lib.enableFeature false "extension-upgrades-install")
+      (lib.enableFeature true "extension-upgrades-install")
       (lib.withFeatureAs true "pgconfig" "${postgresql.pg_config}/bin/pg_config")
       (lib.withFeatureAs true "gdalconfig" "${gdal}/bin/gdal-config")
       (lib.withFeatureAs true "jsondir" (lib.getDev json_c))
```

I get following files installed in package:

```
ls -lahF ./result/share/postgresql/extension/ | grep "postgis--"
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.0.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.0.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.0.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.0.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.0.4--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.0.5--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.0.6--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.0.7--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.1.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.1.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.1.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.1.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.1.4--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.1.5--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.1.6--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.1.7--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.1.8--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.1.9--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.2.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.2.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.2.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.2.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.2.4--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.2.5--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.2.6--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.2.7--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.2.8--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.10--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.11--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.4--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.5--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.6--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.7--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.8--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.3.9--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.4.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.4.10--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.4.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.4.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.4.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.4.4--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.4.5--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.4.6--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.4.7--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.4.8--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.4.9--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.5.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.5.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.5.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.5.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.5.4--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.5.5--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.5.6--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.5.7--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.5.8--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--2.5.9--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.10--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.11--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.4--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.5--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.6--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.7--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.8--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.0.9--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.10--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.11--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.12--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.4--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.5--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.6--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.7--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.8--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.1.9--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.2.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.2.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.2.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.2.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.2.4--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.2.5--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.2.6--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.2.7--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.2.8--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.3.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.3.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.3.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.3.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.3.4--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.3.5--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.3.6--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.3.7--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.3.8--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.4.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.4.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.4.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.4.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.4.4--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.5.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.5.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.5.2--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.5.3--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.6.0--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.6.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
lrwxrwxrwx 119 root root   31 Jan  1  1970 postgis--3.6.1dev--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
-r--r--r--   3 root root 7.2M Jan  1  1970 postgis--3.6.1.sql
-r--r--r--   3 root root 7.5M Jan  1  1970 postgis--ANY--3.6.1.sql
-r--r--r--   3 root root  109 Jan  1  1970 postgis--TEMPLATED--TO--ANY.sql
-r--r--r--   3 root root 7.6M Jan  1  1970 postgis--unpackaged--3.6.1.sql
-r--r--r--  10 root root   22 Jan  1  1970 postgis--unpackaged.sql
```
