From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: Do not rebuild Navidrome when using plugins, to plugin selector
Date: Tue, 06 Oct 2026 14:28:18 +0000
Message-ID: <570661.rc4196532834@nixpkgs.nixlore.dev>
In-Reply-To: <570661.rc4190035404@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev> <570661.rc4190035404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661#discussion_r4196532834
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/navidrome.nix b/nixos/tests/navidrome.nix
> @@ -1,26 +1,23 @@
> [...]
> -        };
> +  nodes.machine = {
> +    services.navidrome = {
> +      enable = true;
> +      withPlugins = p: [
> +        # basic go plugin
> +        p.listenbrainz-daily-playlist
> +        # uses bundleName instead of pname

I won't remove it from the test, but just remove the comment.
