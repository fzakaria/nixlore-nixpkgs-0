From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] silver-searcher-ng: Bring back silver-searcher with PCRE2 support
Date: Fri, 12 Jun 2026 20:12:27 +0000
Message-ID: <530882.rc3405999545@nixpkgs.nixlore.dev>
In-Reply-To: <530882@nixpkgs.nixlore.dev>
References: <530882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530882#discussion_r3405999545
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silver-searcher/package.nix b/pkgs/by-name/si/silver-searcher/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "silver-searcher";
> +  version = "3.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "timschumi";
> +    repo = "ag";

I understand this is your own fork in order to bring PCRE2 to the silver searcher. This is a weird situation right now since ag upstream seems to be dead (?) but at the same time it would be weird to replace the `silver-searcher` package name, which was previously the original ag, with a downstream fork.

All in all I think it would be better to use a distinct name for this fork and refer to it in the throw message as an alternative as to notify users that this is not the upstream project.
