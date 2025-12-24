From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: drop bundled plugins
Date: Wed, 24 Dec 2025 21:02:40 +0000
Message-ID: <470147.rc2646252778@nixpkgs.nixlore.dev>
In-Reply-To: <470147.rc2646250613@nixpkgs.nixlore.dev>
References: <470147@nixpkgs.nixlore.dev> <470147.rc2646250613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470147#discussion_r2646252778
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
> @@ -8,92 +8,19 @@
> [...]
>            plugin
> -        else if byId ? "${plugin}" then
> -          byId."${plugin}" ide.pname ide.buildNumber
> -        else if byName ? "${plugin}" then
> -          byName."${plugin}" ide.pname ide.buildNumber
>          else
> -          throw "Could not resolve plugin ${plugin}";
> +          throw "Could not resolve plugin ${plugin}. Note that plugins can no longer be added by name/ID since NixOS 26.05.";

Also, this error should no longer be about "resolving pulgins". Instead it should be a deprecation notice along the lines of

> `addPlugins` no longer supports resolving plugin name or id strings. Please supply a derivation instead.

```suggestion
        lib.throwIfNot (lib.isDerivation) "addPlugins no longer supports resolving plugin name or id strings. Please supply a derivation instead" plugin;
```

(will probably need formatting, may benefit from improved wording)
