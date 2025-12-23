From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: drop bundled plugins
Date: Tue, 23 Dec 2025 01:34:36 +0000
Message-ID: <470147.rc2641674362@nixpkgs.nixlore.dev>
In-Reply-To: <470147.patch.1daa63c6d381@nixpkgs.nixlore.dev>
References: <470147@nixpkgs.nixlore.dev> <470147.patch.1daa63c6d381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470147#discussion_r2641674362
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
> @@ -3,26 +3,37 @@ The jdk is in `pkgs/development/compilers/jetbrains-jdk`.
> [...]
> - - Example: `jetbrains.plugins.addPlugins jetbrains.pycharm-professional [ "nixidea" ]`
> - - The list can also contain drvs giving the directory contents of the plugin (this is how you use a plugin not added to nixpkgs) or a single `.jar` (executable). For an example, look at the implementation of `fetchPluginSrc` in `plugins/default.nix`.
> + - Get the IDE you want and call `jetbrains.plugins.addPlugins` with a list of plugins you want to add.
> + - The list has to contain contain drvs giving the directory contents of the plugin or a single `.jar` (executable).
> +
> +Nixpkgs no longer bundles plugins, however you can use third-party plugin sources, such as
> +[nix-jetbrains-plugins](https://github.com/nix-community/nix-jetbrains-plugins).
> +Note that some plugins may not work as-is as they are packaged in a way that isn't compatible with NixOS.

```suggestion
Note that some plugins may not work without modification, if they are packaged in a way that is incompatible with NixOS.
```
