From: "Mikail-Durak" <Mikail-Durak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql18Packages.plpython3: ModuleNotFoundError when trying to use any python module
Date: Wed, 08 Jul 2026 11:57:06 +0000
Message-ID: <539578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539578
X-GitHub-Login: Mikail-Durak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Importing extra python packages in a plypthon3u function fails with ModuleNotFoundError.

I've installed the packages using:
```
extensions = ps: [
      ps.pg_cron
      ps.pgjwt
      ps.pgvector
      ps.postgis
      (ps.plpython3.withPackages (
        pyps: with pyps; [
          base58
          geopy
          pillow
          requests
          urllib3
          cryptography
          pyjwt
        ]
      ))
    ];
```
Created the extension in the database:
```
                                              List of installed extensions
       Name        | Version | Default version |   Schema   |                        Description                         
-------------------+---------+-----------------+------------+------------------------------------------------------------
 btree_gist        | 1.8     | 1.8             | public     | support for indexing common datatypes in GiST
 citext            | 1.8     | 1.8             | public     | data type for case-insensitive character strings
 hstore            | 1.8     | 1.8             | public     | data type for storing sets of (key, value) pairs
 hstore_plpython3u | 1.0     | 1.0             | public     | transform between hstore and plpython3u
 pgcrypto          | 1.4     | 1.4             | public     | cryptographic functions
 pgjwt             | 0.2.0   | 0.2.0           | jwt        | JSON Web Token API for Postgresql
 plpgsql           | 1.0     | 1.0             | pg_catalog | PL/pgSQL procedural language
 plpython3u        | 1.0     | 1.0             | pg_catalog | PL/Python3U untrusted procedural language
 postgis           | 3.6.2   | 3.6.4           | public     | PostGIS geometry and geography spatial types and functions
 vector            | 0.8.2   | 0.8.3           | public     | vector data type and ivfflat and hnsw access methods
```
Created a plypthon3u function like this:
```
CREATE OR REPLACE FUNCTION util.decode_base58
        ( p_base58 text
        )
    RETURNS bytea as $$
        from base58 import b58decode

        return b58decode (p_base58)
    $$ LANGUAGE plpython3u
    LEAKPROOF
    IMMUTABLE
    RETURNS NULL ON NULL INPUT
    SECURITY INVOKER
    SET search_path = public, pg_temp;
```
Running the function returns ERROR:  ModuleNotFoundError

### Steps to reproduce

- Add plpython3 with extra packages to the services.postgresql.extensions list.
- Run CREATE EXTENSION IF NOT EXISTS plpython3u; on the desired database.
- Create a plpyhton3u function where one of the python packages gets imported
- Call the plypthon3u function

### Expected behaviour

Successful import of the extra python package.

### Screenshots

_No response_

### Relevant log output
```console
Jul 08 13:52:43 pc105 postgres[182530]: [182530] ERROR:  ModuleNotFoundError: No module named 'base58'
Jul 08 13:52:43 pc105 postgres[182530]: [182530] CONTEXT:  Traceback (most recent call last):
Jul 08 13:52:43 pc105 postgres[182530]:           PL/Python function "decode_base58", line 2, in <module>
Jul 08 13:52:43 pc105 postgres[182530]:             from base58 import b58decode
Jul 08 13:52:43 pc105 postgres[182530]:         PL/Python function "decode_base58"
Jul 08 13:52:43 pc105 postgres[182530]: [182530] STATEMENT:  select util.decode_base58('ababab');
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.95, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

@NixOS/postgres

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539578
