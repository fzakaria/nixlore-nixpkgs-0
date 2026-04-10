From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Fri, 10 Apr 2026 18:37:46 +0000
Message-ID: <507728.rc3066110980@nixpkgs.nixlore.dev>
In-Reply-To: <507728.rc3066001891@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.rc3066001891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3066110980
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -85,6 +87,84 @@ let
> [...]
> +                  ;;
> +              esac
> +            done
> +
> +        for bin in ${binaryName} chrome_crashpad_handler chrome-sandbox; do
> +          [ -f "$app_dir/$bin" ] || continue
> +          chmod +x "$app_dir/$bin"
> +          patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} "$app_dir/$bin"

> FHSenv

I don't wanna give up so easily, I'm right now poking with the binary again, from what I understand it's a Rust binary that uses SQLite (installer.db) to track a install state, downloads delta or full packages , extracts the tars and creates the `app-<version>/`

Maybe worst case scenario we can just "steal" the download urls (and other other needed logic) from that binary and boostrap by ourselves?

EDIT:

The `updater_bootstrap` always downloads the latest dev version, which is obv not what we want, and there's no way to make it do otherwise.

As far as I could tell (tried looking for any extra args or env variables or config files, there's `pinned_update` as a concept in installer.db, but there is no way to pre-seed it as the binary creates the db fresh on each start up) there's no way for us to make the CLI download a specific version

So I think it might be best to just bootstrap it ourselves?
