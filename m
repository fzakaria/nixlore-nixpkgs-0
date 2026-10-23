From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] doc/modules: describe the generic modules of a package
Date: Fri, 23 Oct 2026 14:13:19 +0000
Message-ID: <577887.patch.fda82800788e@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/fda82800788ee70e4aef476988ee20224dc8e67b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the section "Modules of a package" to the chapter "Generic" of the
Nixpkgs manual. It tells the layout of `modules/generic/pkgs`, how a package
and a NixOS module get the configuration files from `pkgs.configFiles`, and
what `settings` contains.

Assisted-by: Claude:claude-opus-5-5
---
 doc/modules/generic.chapter.md | 44 ++++++++++++++++++++++++++++++++++
 doc/redirects.json             |  9 +++++++
 2 files changed, 53 insertions(+)

diff --git a/doc/modules/generic.chapter.md b/doc/modules/generic.chapter.md
index 2a14812160e0..04e92918f803 100644
--- a/doc/modules/generic.chapter.md
+++ b/doc/modules/generic.chapter.md
@@ -13,4 +13,48 @@ list-id: configuration-variable-list
 source: ../options-modules-generic-meta-maintainers.json
 ```
 
+## Modules of a package {#modules-generic-pkgs}
+
+`modules/generic/pkgs/by-name/<shard>/<package>` has the generic modules of a package.
+Thus NixOS, modular services and systems outside of Nixpkgs can share them, and the sandbox that builds the NixOS manual contains them.
+
+A file in `pkgs/by-name` must not refer to a path outside of its package directory (`nixpkgs-vet` check NPV-123).
+Thus a package gets its modules from the `path` argument of `callPackage`:
+
+```nix
+path + "/modules/generic/pkgs/by-name/my/my-program"
+```
+
+### Configuration files {#modules-generic-pkgs-config-files}
+
+`config-files.nix` has the inputs of `pkgs.configFiles`, and refers to `config-module.nix`, which has the options of the program.
+`pkgs.configFiles` evaluates these modules. `portable.files` has the configuration files, and `portable.directory` is a directory that holds them.
+The package exposes the result as `passthru.configFiles`, and the file of the program as `passthru.configModule`.
+
+`config-module.nix` must work where no `pkgs` module argument exists, for example in a modular service.
+Thus it is a function that takes the packages that it needs and returns a module, as `service.nix` of a modular service is:
+
+```nix
+{ formats }:
+
+{ config, lib, ... }:
+let
+  format = formats.ini { };
+in
+{
+  # ...
+}
+```
+
+`config-files.nix` puts this file in `moduleFiles`, and `pkgs.configFiles` gets the arguments from `pkgs`.
+
+A NixOS module imports `config-files.nix` by path, not from the attribute of the package, because the sandbox that builds the option documentation has no packages.
+For example, `nixos/modules/services/hardware/lact.nix` imports `la/lact/config-files.nix`.
+See `pkgs.configFiles` in `pkgs/pkgs-lib/config-files.nix`.
+
+### `settings` {#modules-generic-pkgs-settings}
+
+As [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) specifies, an option named `settings` has the contents of a configuration file.
+For example, `services.lact.settings` has the contents of the configuration file of `lact`.
+
 [class]: https://nixos.org/manual/nixpkgs/unstable/#module-system-lib-evalModules-param-class
diff --git a/doc/redirects.json b/doc/redirects.json
index 198b530e723a..3f3068e3c7b1 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -269,6 +269,15 @@
   "modules-generic-meta-maintainers": [
     "index.html#modules-generic-meta-maintainers"
   ],
+  "modules-generic-pkgs": [
+    "index.html#modules-generic-pkgs"
+  ],
+  "modules-generic-pkgs-config-files": [
+    "index.html#modules-generic-pkgs-config-files"
+  ],
+  "modules-generic-pkgs-settings": [
+    "index.html#modules-generic-pkgs-settings"
+  ],
   "neovim": [
     "index.html#neovim"
   ],
