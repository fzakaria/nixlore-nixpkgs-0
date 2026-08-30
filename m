From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sun, 30 Aug 2026 20:35:18 +0000
Message-ID: <541813.rc3890463772@nixpkgs.nixlore.dev>
In-Reply-To: <541813.rc3889732497@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.rc3889732497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3890463772
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/navidrome.nix b/nixos/tests/navidrome.nix
> @@ -7,9 +7,18 @@
>      {
>        services.navidrome = {
>          enable = true;
> -        plugins = with pkgs.navidromePlugins; [
> +        plugins = with pkgs.pkgsCross.wasi32.navidromePlugins; [

```diff
index 63f114727c5f..5c0bce91bf8e 100644
--- a/nixos/tests/navidrome.nix
+++ b/nixos/tests/navidrome.nix
@@ -1,4 +1,4 @@
-{ pkgs, ... }:
+{ pkgsCross, ... }:
 {
   name = "navidrome";
 
@@ -7,7 +7,7 @@
     {
       services.navidrome = {
         enable = true;
-        plugins = with pkgs.pkgsCross.wasi32.navidromePlugins; [
+        plugins = with pkgsCross.wasi32.navidromePlugins; [
           # basic go plugin
           listenbrainz-daily-playlist
           # uses bundleName instead of pname
```

or

```diff
index 63f114727c5f..915f5cdb4b7f 100644
--- a/nixos/tests/navidrome.nix
+++ b/nixos/tests/navidrome.nix
@@ -1,13 +1,13 @@
-{ pkgs, ... }:
+{ ... }:
 {
   name = "navidrome";
 
   nodes.machine =
-    { ... }:
+    { pkgsCross, ... }:
     {
       services.navidrome = {
         enable = true;
-        plugins = with pkgs.pkgsCross.wasi32.navidromePlugins; [
+        plugins = with pkgsCross.wasi32.navidromePlugins; [
           # basic go plugin
           listenbrainz-daily-playlist
           # uses bundleName instead of pname
```

```
❯ nix-build -A navidrome.passthru.tests
error:
       … while evaluating the attribute 'drvPath'
         at /home/tebriel/work/src/github.com/nixos/nixpkgs/lib/customisation.nix:416:11:
          415|         // {
          416|           drvPath =
             |           ^
          417|             assert condition;

       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'pkgsCross' missing
       at /home/tebriel/work/src/github.com/nixos/nixpkgs/lib/modules.nix:730:33:
          729|             "noting that argument `${name}` is not externally provided, so querying `_module.args` instead, requiring `config`"
          730|             config._module.args.${name}
             |                                 ^
          731|           )

       note: trace involved the following derivations:
       derivation 'vm-test-run-navidrome'
       derivation 'nixos-test-driver-navidrome'
       derivation 'driverConfiguration.json'
       derivation 'nixos-vm'
       derivation 'navidrome-0.63.2'
```

Unless I've misunderstood neither of these works. Other tests in `nixos/tests` using `pkgsCross` also use it as part of `pkgs`.
