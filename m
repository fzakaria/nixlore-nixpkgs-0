From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] bun.fetchDeps: make reproducable with os-cpu settings
Date: Mon, 29 Dec 2025 05:08:20 +0000
Message-ID: <474966.patch.c77211d746be@nixpkgs.nixlore.dev>
In-Reply-To: <474966@nixpkgs.nixlore.dev>
References: <474966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474966/commits/c77211d746be21acdafb3955f68a727edad2b5c4
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makes the os and cpu settings platform independent by making them build flags
---
 .../javascript.section.md                     | 19 +++++++++++++++++++
 doc/redirects.json                            |  3 +++
 pkgs/by-name/bu/bun/hooks/default.nix         |  8 ++++++++
 pkgs/by-name/cu/cup-docker/package.nix        |  2 +-
 4 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 1f9c506a26a8..ca76df04461f 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -592,6 +592,25 @@ stdenv.mkDerivation (finalAttrs: {
 })
 ```
 
+#### Dealing with CPU/OS specific dependencies {#javascript-bun-oscpu}
+
+Some bun dependencies may require OS or CPU architecture specific dependency variations. With the `os` and `cpu` attributes in `fetchDeps`, you can specify which to fetch. By default the fetcher will get all CPU architectures for linux, darwin and freebsd.
+
+For example: if your package is linux x86-64 and aarch64 only, you could do the following:
+
+```nix
+{
+  #...
+  bunDeps = bun.fetchDeps {
+    #...
+    os = [ "linux" ];
+    cpu = [
+      "x64"
+      "arm64"
+    ];
+  };
+}
+```
 
 #### Dealing with `sourceRoot` {#javascript-bun-sourceRoot}
 
diff --git a/doc/redirects.json b/doc/redirects.json
index e49e211f173b..7d3bceec111a 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3491,6 +3491,9 @@
   "javascript-bun": [
     "index.html#javascript-bun"
   ],
+  "javascript-bun-oscpu": [
+    "index.html#javascript-bun-oscpu"
+  ],
   "javascript-bun-sourceRoot": [
     "index.html#javascript-bun-sourceRoot"
   ],
diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
index b0473b6c288a..1f4f17ac6ce5 100644
--- a/pkgs/by-name/bu/bun/hooks/default.nix
+++ b/pkgs/by-name/bu/bun/hooks/default.nix
@@ -19,6 +19,12 @@
         workspaces ? [ ],
         preInstall ? "",
         installFlags ? [ ],
+        os ? [
+          "linux"
+          "darwin"
+          "freebsd"
+        ],
+        cpu ? [ "*" ],
         outputHash,
         outputHashAlgo,
         ...
@@ -58,6 +64,8 @@
               bun install \
                   --force \
                   ${lib.escapeShellArgs (lib.map (package: "--filter=${package}") workspaces)} \
+                  ${lib.escapeShellArgs (lib.map (os: "--os=${os}") os)} \
+                  ${lib.escapeShellArgs (lib.map (cpu: "--cpu=${cpu}") cpu)} \
                   ${lib.escapeShellArgs installFlags} \
                   --frozen-lockfile
 
diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
index d15b0160b44a..1224babba17a 100644
--- a/pkgs/by-name/cu/cup-docker/package.nix
+++ b/pkgs/by-name/cu/cup-docker/package.nix
@@ -27,7 +27,7 @@ let
         src
         sourceRoot
         ;
-      hash = "sha256-wxkF4JCN6+5dyMTPkH3b/TQbdguiCIyx7OBIRE+k0YE=";
+      hash = "sha256-7s4jr+39evDk7SsUlTWTNUMAezm5qi0k5xkTlkpWcbc=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/web";
