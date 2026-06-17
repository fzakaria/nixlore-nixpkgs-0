From: "asmundo" <asmundo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flyway: 12.0.0 -> 12.8.1
Date: Wed, 17 Jun 2026 08:58:03 +0000
Message-ID: <532587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532587
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates flyway from 12.0.0 to 12.8.1.

12.8.1 adds new native-connector database plugins (notably `flyway-database-nc-cassandra`) under `lib/flyway`. These are discovered via Java's `ServiceLoader`, but instantiating them requires their JDBC driver dependencies which live in driver subdirectories the wrapper classpath did not include (`drivers/cassandra`, `drivers/aws`, `drivers/gcp`, `drivers/couchbase`, `drivers/mongo`). Without them flyway crashes on **every** invocation (including `flyway version`) with:

```
java.util.ServiceConfigurationError: org.flywaydb.core.extensibility.Plugin:
  org.flywaydb.database.nc.cassandra.CassandraDatabase Unable to get public no-arg constructor
```

The wrapper classpath has been extended with those subdirectories to match the upstream launcher script. Verified that `flyway version` runs cleanly and `passthru.tests.version` passes.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Ran the package's `passthru.tests`
- [x] `flyway version` runs successfully

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532587
base-commit: 21291569b82686b5820bd087216156d7f4ebd0ad
