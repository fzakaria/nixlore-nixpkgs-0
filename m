From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] doc: add chapter for fetchTraefikPlugin
Date: Mon, 16 Feb 2026 10:01:43 +0000
Message-ID: <490985.patch.6695f67de57c@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985/commits/6695f67de57cc4a62eeae85c433728850360d067
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 doc/build-helpers/fetchers.chapter.md | 72 +++++++++++++++++++++++++++
 doc/redirects.json                    | 12 +++++
 2 files changed, 84 insertions(+)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index edb9ab4e0243..b38f3bb8bb77 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -1066,3 +1066,75 @@ fetchItchIo {
   upload = "13371354";
 }
 ```
+
+## `fetchTraefikPlugin` {#sec-pkgs-fetchers-fetchtraefikplugin}
+
+This specialised fetcher can build local [Traefik](https://traefik.io) plugins in a format expected by the `experimental.localPlugins` option in a Traefik static configuration file. Built using [extendMkDerivation](https://noogle.dev/f/lib/customisation/extendMkDerivation) based on `fetchzip` {#sec-pkgs-fetchers-fetchzip}, meaning it accepts all parameters that fetchzip does.
+
+::::{.example #ex-fetchers-fetchtraefikplugin}
+# Building a Traefik plugin hosted on `plugins.traefik.io`
+
+The following recipe shows how to use `fetchTraefikPlugin` to fetch the `geoblock` Traefik plugin at version `0.3.3`:
+
+```nix
+{ fetchTraefikPlugin }:
+fetchTraefikPlugin {
+  plugin = "geoblock";
+  owner = "PascalMinder";
+  version = "0.3.3";
+  hash = "sha256-gLhihjsBJEKGzpIwWzu/zmvLJbqnqXsF8ZiJWWKwDIA=";
+}
+```
+
+After building the recipe, the derivation output will set up the appropriate paths expected by Traefik:
+
+```shell
+$ nix-build
+(output removed for clarity)
+/nix/store/m68kmlay1vdjzqjq7144r6ra885fd8l8-geoblock-0.3.3
+
+$ tree /nix/store/m68kmlay1vdjzqjq7144r6ra885fd8l8-geoblock-0.3.3
+/nix/store/m68kmlay1vdjzqjq7144r6ra885fd8l8-geoblock-0.3.3
+└── src
+    └── github.com
+        └── PascalMinder
+            └── geoblock
+                ├── docker
+                │   ├── dev-geoblock
+                │   │   └── docker-compose.yml
+                │   └── traefik-config
+                │       ├── dynamic-configuration.yml
+                │       └── traefik.yml
+                ├── lrucache
+                │   ├── lru.go
+                │   ├── lru_interface.go
+                │   └── lru_test.go
+                ├── LICENSE
+                ├── Makefile
+                ├── geoblock.go
+                ├── geoblock_test.go
+                ├── go.mod
+                └── readme.md
+```
+
+::::
+
+### Parameters {#sec-pkgs-fetchers-fetchtraefikplugin-parameters}
+
+- `plugin`: The plugin name, usually lowercase.
+
+- `owner`: The author of the plugin.
+
+- `version`: The version of the plugin, without the `v` prefix.
+
+- `hash`: The resulting hash of the derivation.
+
+#### Optional parameters {#sec-pkgs-fetchers-fetchtraefikplugin-parameters-optional}
+
+- `provider`: The forge hosting the plugin. This defaults to `github.com`, as most Traefik plugins are hosted on GitHub, but the fetcher will always fetch plugins from `plugins.traefik.io`, regardless of upstream provider.
+
+- `pname`: Defaults to the value of `plugin`.
+
+- `name`: Defaults to `${pname}-${version}`.
+
+- `meta`: Defaults to `{ }`, but can be configured similarly to any other package.
diff --git a/doc/redirects.json b/doc/redirects.json
index d1e475fa4aa0..faaa7d8aefb0 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -120,6 +120,9 @@
   "ex-modularServiceCompliance-nixos": [
     "index.html#ex-modularServiceCompliance-nixos"
   ],
+  "ex-fetchers-fetchtraefikplugin": [
+    "index.html#ex-fetchers-fetchtraefikplugin"
+  ],
   "ex-pkgs-replace-vars": [
     "index.html#ex-pkgs-replace-vars",
     "index.html#ex-pkgs-substituteAll",
@@ -786,6 +789,15 @@
   "sec-debug": [
     "index.html#sec-debug"
   ],
+  "sec-pkgs-fetchers-fetchtraefikplugin": [
+    "index.html#sec-pkgs-fetchers-fetchtraefikplugin"
+  ],
+  "sec-pkgs-fetchers-fetchtraefikplugin-parameters": [
+    "index.html#sec-pkgs-fetchers-fetchtraefikplugin-parameters"
+  ],
+  "sec-pkgs-fetchers-fetchtraefikplugin-parameters-optional": [
+    "index.html#sec-pkgs-fetchers-fetchtraefikplugin-parameters-optional"
+  ],
   "sec-prefer-remote-fetch": [
     "index.html#sec-prefer-remote-fetch"
   ],
