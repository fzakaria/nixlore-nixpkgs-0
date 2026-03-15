From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: drop
Date: Sun, 15 Mar 2026 21:48:05 +0000
Message-ID: <499611.rc2937400928@nixpkgs.nixlore.dev>
In-Reply-To: <499611.rc2935693929@nixpkgs.nixlore.dev>
References: <499611@nixpkgs.nixlore.dev> <499611.rc2935693929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499611#discussion_r2937400928
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -718,12 +718,6 @@
> [...]
>      "index.html#module-services-suwayomi-server-extra-config"
>    ],
> -  "module-services-immich": [
> -    "index.html#module-services-immich"
> -  ],
> -  "module-services-immich-vectorchord-migration": [
> -    "index.html#module-services-immich-vectorchord-migration"
> -  ],

I have tried the following patch, but the manual still fails to build :thinking: 

```diff
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index be546b0ce61705..bc3d9bf4f958f1 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -2220,6 +2220,11 @@
   "sec-release-26.05-incompatibilities": [
     "release-notes.html#sec-release-26.05-incompatibilities"
   ],
+  "sec-release-26.05-incompatibilities-immich-pgvectors-removed": [
+    "release-notes.html#sec-release-26.05-incompatibilities-immich-pgvectors-removed",
+    "index.html#module-services-immich",
+    "index.html#module-services-immich-vectorchord-migration"
+  ],
   "sec-release-26.05-notable-changes": [
     "release-notes.html#sec-release-26.05-notable-changes"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 862b3e88ae86e4..dcf99a83b7b4ac 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -382,7 +382,7 @@

 - `linux_libre` & `linux_latest_libre` have been removed due to a lack of maintenance.

-- Immich now has support for [VectorChord](https://github.com/tensorchord/VectorChord) when using the PostgreSQL configuration provided by `services.immich.database.enable`, which replaces `pgvecto-rs`. VectorChord support can be toggled with the option `services.immich.database.enableVectorChord`. Additionally, `pgvecto-rs` support is now disabled from NixOS 25.11 onwards using the option `services.immich.database.enableVectors`. This option will be removed fully in the future once Immich drops support for `pgvecto-rs` fully. See [Immich migration instructions](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/web-apps/immich.md#migrating-from-pgvecto-rs-to-vectorchord-pre-2511-installations-module-services-immich-vectorchord-migration).
+- Immich now has support for [VectorChord](https://github.com/tensorchord/VectorChord) when using the PostgreSQL configuration provided by `services.immich.database.enable`, which replaces `pgvecto-rs`. VectorChord support can be toggled with the option `services.immich.database.enableVectorChord`. Additionally, `pgvecto-rs` support is now disabled from NixOS 25.11 onwards using the option `services.immich.database.enableVectors`. This option will be removed fully in the future once Immich drops support for `pgvecto-rs` fully. See [Immich migration instructions](#module-services-immich-vectorchord-migration).

 - It is now possible to configure the default source address using the new options [networking.defaultGateway.source](#opt-networking.defaultGateway.source),
   [networking.defaultGateway6.source](#opt-networking.defaultGateway6.source).
diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 957f80a7d12b3c..dec1b7df30d3cf 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -138,7 +138,7 @@ of pulling the upstream container image from Docker Hub. If you want the old beh

 - Ethercalc and its associated module have been removed, as the package is unmaintained and cannot be installed from source with npm now.

-- `services.immich` no longer supports pgvecto.rs since the package has been removed from nixpkgs.
+- []{#sec-release-26.05-incompatibilities-immich-pgvectors-removed} `services.immich` no longer supports pgvecto.rs since the package has been removed from nixpkgs.
   As a result, options `services.immich.database.enableVectors` and `services.immich.database.enableVectorchord` have been removed, and VectorChord is now always used.
   If you have not completed the migration yet, ensure you completely remove the extension from your database before upgrading by following the [migration guide](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/web-apps/immich.md#migrating-from-pgvecto-rs-to-vectorchord-pre-2511-installations-module-services-immich-vectorchord-migration).
```

```
RuntimeError: failed to render manual manual.md
error:
        failed to render manual manual.md

caused by:
        rendering release-notes/release-notes.md

caused by:
        rendering release-notes/rl-2511.section.md

caused by:
bad local reference, id #module-services-immich-vectorchord-migration not known
```

Feel free to open a PR yourself btw
