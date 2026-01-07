From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.gem: add structuredAttrs support
Date: Wed, 07 Jan 2026 19:50:54 +0000
Message-ID: <472390.rc2669867781@nixpkgs.nixlore.dev>
In-Reply-To: <472390.patch.79f96273b268@nixpkgs.nixlore.dev>
References: <472390@nixpkgs.nixlore.dev> <472390.patch.79f96273b268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472390#discussion_r2669867781
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -256,7 +260,7 @@ lib.makeOverridable (
>                --backtrace \
>                --no-env-shebang \
>                ${documentFlag} \
> -              $gempkg $gemFlags -- $buildFlags

I think this breaks passing multiple buildFlags without structuredAttrs - they will be passed as a single argument, but need to be split by whitespace.

Have a look at some of the setup hooks that I fixed quite a while ago. Look for `concatTo flagsArray ...` for the pattern to use to transparently support both structuredAttrs false and true.
