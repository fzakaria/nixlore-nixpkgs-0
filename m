From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bazarr: add settings option
Date: Mon, 11 May 2026 17:54:42 +0000
Message-ID: <507378.r4266101526@nixpkgs.nixlore.dev>
In-Reply-To: <507378@nixpkgs.nixlore.dev>
References: <507378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507378#pullrequestreview-4266101526
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR could be improved in a couple ways.

Even though it's copying the merging logic from adguardhome, `yaml-merge` seems to be abandoned. There haven't been any commits in over 4 years, and there are no maintainers on the nix package. Since you're already pulling in `yq-go` for testing, I think you could modify the script to use it directly.

More importantly though, it seems like a bad idea specifically for `bazarr` to layer on another config merging mechanism, since it already uses `Dynaconf` on the backend. That means `bazarr` reads `DYNACONF_*` env vars natively at startup, with env values taking precedence over file values at load time. Using that would reduce the maintenance surface for nixpkgs maintainers.

Also, it would mirror the rest of the servarr family's modules. See [`mkServarrSettingsEnvVars`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/servarr/settings-options.nix) which flattens their settings into env vars like `<APP>__SECTION__KEY`.

Happy to take a stab at the rework if you'd rather not redo this yourself.

cc @diogotcorreia
