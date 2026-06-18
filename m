From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Thu, 18 Jun 2026 02:03:19 +0000
Message-ID: <492436.rc3432549958@nixpkgs.nixlore.dev>
In-Reply-To: <492436.rc3406803420@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.rc3406803420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3432549958
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/update.sh b/pkgs/by-name/au/authentik/update.sh
> @@ -0,0 +1,190 @@
> [...]
> +root="$(dirname "$(readlink -f "$0")")"
> +json="$root/source.json"
> +fake="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
> +
> +if [[ -n "$authentikVersion" ]]; then
> +  authentikTag="version/$authentikVersion"
> +else
> +  authentikTag="$(curl -fsS https://api.github.com/repos/goauthentik/authentik/releases/latest | jq -r '.tag_name')"

You should at least also check `.draft` and `.prerelease`.
[*nix-update*](https://github.com/Mic92/nix-update/blob/fbed51edf569f120cba9da7fe39c9626f73f9449/nix_update/version/github.py#L112-L113) has a few comments on the GitHub Releases.
Generally that endpoint is kind of a mess to work with, but it should largely be fine for what this script is doing.
Regrettably *nix-update* doesn't seem to have an option to just print the latest version and then exit.

Here's a much too verbose one printing just the lexicographically latest release in one go avoiding drafts and prereleases:
```bash
jq -r '[.[] | select(.draft or .prerelease | not).tag_name] | sort_by(capture("\\Aversion/(?<year>\\d{4})\\.(?<month>\\d{1,2})\\.(?<patch>\\d+)\\z") | [.year, .month, .patch] | map(tonumber)) | last'
```
You can basically copy everything in the first set of brackets since the *rg* and *sort* do the heavy lifting in your version.
