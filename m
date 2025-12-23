From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: drop bundled plugins
Date: Tue, 23 Dec 2025 01:31:17 +0000
Message-ID: <470147.rc2641670395@nixpkgs.nixlore.dev>
In-Reply-To: <470147.patch.1daa63c6d381@nixpkgs.nixlore.dev>
References: <470147@nixpkgs.nixlore.dev> <470147.patch.1daa63c6d381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470147#discussion_r2641670395
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
> @@ -3,26 +3,37 @@ The jdk is in `pkgs/development/compilers/jetbrains-jdk`.
> [...]
> -\*: Plugins marked as broken in nixpkgs are skipped: When updating/fixing plugins, please check the `broken-plugins` in `plugins/tests.nix` and update it if needed.
> -
>  ## How to use plugins:
> - - Get the ide you want and call `jetbrains.plugins.addPlugins` with a list of plugins you want to add.
> - - The list of plugins can be a list of ids or names (as in `plugins/plugins.json`)
> - - Example: `jetbrains.plugins.addPlugins jetbrains.pycharm-professional [ "nixidea" ]`
> - - The list can also contain drvs giving the directory contents of the plugin (this is how you use a plugin not added to nixpkgs) or a single `.jar` (executable). For an example, look at the implementation of `fetchPluginSrc` in `plugins/default.nix`.
> + - Get the IDE you want and call `jetbrains.plugins.addPlugins` with a list of plugins you want to add.

```suggestion
 - Pass your IDE package and a list of plugin packages to `jetbrains.plugins.addPlugins`.
   E.g. `pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea [ ideavim ]`
```
