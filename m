From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution{,WithPlugins}: move to pkgs/by-name
Date: Sun, 06 Sep 2026 03:26:50 +0000
Message-ID: <556534.rc3942826009@nixpkgs.nixlore.dev>
In-Reply-To: <556534.patch.b07e33a3c21e@nixpkgs.nixlore.dev>
References: <556534@nixpkgs.nixlore.dev> <556534.patch.b07e33a3c21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556534#discussion_r3942826009
X-GitHub-Login: mdaniels5757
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

Would it be coherent to have `evolutionWithPlugins.override { plugins = [ evolution-ews ]; }` ? (i.e. is `evolution` actually not required?) If it is required, then probably it shouldn't be in the list.
