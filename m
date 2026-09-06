From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution{,WithPlugins}: move to pkgs/by-name
Date: Sun, 06 Sep 2026 12:41:55 +0000
Message-ID: <556534.rc3943958150@nixpkgs.nixlore.dev>
In-Reply-To: <556534.rc3942826009@nixpkgs.nixlore.dev>
References: <556534@nixpkgs.nixlore.dev> <556534.rc3942826009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556534#discussion_r3943958150
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evolution/with-plugins.nix b/pkgs/by-name/ev/evolution/with-plugins.nix
> @@ -2,8 +2,13 @@
> [...]
>    makeWrapper,
>    symlinkJoin,
> +  evolution,
>    evolution-data-server,
> -  plugins,
> +  evolution-ews,
> +  plugins ? [
> +    evolution

It does seem somewhat required, at least if you expect it to provide an `evolution` binary. Without `evolution`, you don't get an `evolution` binary.

I thought the interface might have been designed that way to allow disabling the default evolution plugins via `programs.evolution.plugins`, but even there, we override with `plugins = [ pkgs.evolution ] ++ config.programs.evolution.plugins;`.

I'm not entirely sure I understand the design choices made here. Maybe @symphorien or @jtojnar can help (due to your contributions in https://github.com/NixOS/nixpkgs/pull/103135)?

But I guess this also shouldn't block the move to `pkgs/by-name`.
