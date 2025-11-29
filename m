From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresqlPackages.postgis: cannot upgrade from older versions
Date: Sat, 29 Nov 2025 15:35:35 +0000
Message-ID: <466292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466292
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

I have just now upgraded to NixOS 25.11, which upgraded postgis from 3.5.3 to 3.6.1. However, I cannot complete the migration in postgres due to `SELECT postgis_extensions_upgrade();` failing:

```
dawarich=# SELECT postgis_extensions_upgrade();
NOTICE:  Updating extension postgis 3.5.3
ERROR:  extension "postgis" has no update path from version "3.5.3" to version "ANY"
CONTEXT:  SQL statement "ALTER EXTENSION postgis UPDATE TO "ANY";ALTER EXTENSION postgis UPDATE TO "3.6.1""
PL/pgSQL function postgis_extensions_upgrade(text) line 88 at EXECUTE
```

This seems to happen because the `postgis--3.5.3--ANY.sql` file does not exist:

```
❯ l /nix/store/baslx3hmg571ry3qdcyy407b18z303pb-postgis-3.6.1/share/postgresql/extension/
Permissions Size User Date Modified Name
.r--r--r--  1.5k root  1 Jan  1970  address_standardizer--1.0--3.6.1.sql
lrwxrwxrwx     - root  1 Jan  1970  address_standardizer--3.6.1--ANY.sql -> address_standardizer--TEMPLATED--TO--ANY.sql
.r--r--r--  2.0k root  1 Jan  1970  address_standardizer--3.6.1.sql
.r--r--r--  1.5k root  1 Jan  1970  address_standardizer--ANY--3.6.1.sql
.r--r--r--   135 root  1 Jan  1970  address_standardizer--TEMPLATED--TO--ANY.sql
.r--r--r--   206 root  1 Jan  1970  address_standardizer.control
.r--r--r--  505k root  1 Jan  1970  address_standardizer_data_us--3.6.1--3.6.1next.sql
lrwxrwxrwx     - root  1 Jan  1970  address_standardizer_data_us--3.6.1--ANY.sql -> address_standardizer_data_us--TEMPLATED--TO--ANY.sql
.r--r--r--  505k root  1 Jan  1970  address_standardizer_data_us--3.6.1.sql
.r--r--r--  505k root  1 Jan  1970  address_standardizer_data_us--3.6.1next--3.6.1.sql
.r--r--r--  505k root  1 Jan  1970  address_standardizer_data_us--ANY--3.6.1.sql
.r--r--r--   151 root  1 Jan  1970  address_standardizer_data_us--TEMPLATED--TO--ANY.sql
.r--r--r--   131 root  1 Jan  1970  address_standardizer_data_us.control
lrwxrwxrwx     - root  1 Jan  1970  postgis--3.6.1--ANY.sql -> postgis--TEMPLATED--TO--ANY.sql
.r--r--r--  7.5M root  1 Jan  1970  postgis--3.6.1.sql
.r--r--r--  7.9M root  1 Jan  1970  postgis--ANY--3.6.1.sql
.r--r--r--   109 root  1 Jan  1970  postgis--TEMPLATED--TO--ANY.sql
.r--r--r--  7.9M root  1 Jan  1970  postgis--unpackaged--3.6.1.sql
.r--r--r--    22 root  1 Jan  1970  postgis--unpackaged.sql
.r--r--r--   175 root  1 Jan  1970  postgis.control
lrwxrwxrwx     - root  1 Jan  1970  postgis_raster--3.6.1--ANY.sql -> postgis_raster--TEMPLATED--TO--ANY.sql
.r--r--r--  299k root  1 Jan  1970  postgis_raster--3.6.1.sql
.r--r--r--  377k root  1 Jan  1970  postgis_raster--ANY--3.6.1.sql
.r--r--r--   123 root  1 Jan  1970  postgis_raster--TEMPLATED--TO--ANY.sql
.r--r--r--  454k root  1 Jan  1970  postgis_raster--unpackaged--3.6.1.sql
.r--r--r--    22 root  1 Jan  1970  postgis_raster--unpackaged.sql
.r--r--r--   184 root  1 Jan  1970  postgis_raster.control
lrwxrwxrwx     - root  1 Jan  1970  postgis_tiger_geocoder--3.6.1--ANY.sql -> postgis_tiger_geocoder--TEMPLATED--TO--ANY.sql
.r--r--r--  1.1M root  1 Jan  1970  postgis_tiger_geocoder--3.6.1.sql
.r--r--r--  999k root  1 Jan  1970  postgis_tiger_geocoder--ANY--3.6.1.sql
.r--r--r--   139 root  1 Jan  1970  postgis_tiger_geocoder--TEMPLATED--TO--ANY.sql
.r--r--r--  8.0k root  1 Jan  1970  postgis_tiger_geocoder--unpackaged--3.6.1.sql
.r--r--r--   205 root  1 Jan  1970  postgis_tiger_geocoder.control
lrwxrwxrwx     - root  1 Jan  1970  postgis_topology--3.6.1--ANY.sql -> postgis_topology--TEMPLATED--TO--ANY.sql
.r--r--r--  258k root  1 Jan  1970  postgis_topology--3.6.1.sql
.r--r--r--  304k root  1 Jan  1970  postgis_topology--ANY--3.6.1.sql
.r--r--r--   127 root  1 Jan  1970  postgis_topology--TEMPLATED--TO--ANY.sql
.r--r--r--  311k root  1 Jan  1970  postgis_topology--unpackaged--3.6.1.sql
.r--r--r--    22 root  1 Jan  1970  postgis_topology--unpackaged.sql
.r--r--r--   169 root  1 Jan  1970  postgis_topology.control
```

Ubuntu's package has the required files: https://packages.ubuntu.com/questing/all/postgresql-17-postgis-3-scripts/filelist

### Steps to reproduce

1. Install an older version of postgis on postgres
2. Upgrade postgis to 3.6.1
3. (Try to) run `SELECT postgis_extensions_upgrade();`

### Expected behaviour

`SELECT postgis_extensions_upgrade();` should succeed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

3.5.3 -> 3.6.0 PR if needed: https://github.com/NixOS/nixpkgs/pull/446267

If it makes a difference, I'm using PostgreSQL 14 on this host (will update soon ™️ )

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.20251126.2fecba9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/lnikp51ffqsg336rhdph941jiyrf9bfz-source`

### Notify maintainers

@MarcWeber @imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466292
