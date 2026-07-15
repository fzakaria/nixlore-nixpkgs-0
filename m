From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] losslesscut: create a custom `updateScript`, 3.68.0 -> 3.69.0
Date: Wed, 15 Jul 2026 10:48:46 +0000
Message-ID: <541784.rc3586584623@nixpkgs.nixlore.dev>
In-Reply-To: <541784.rc3585534619@nixpkgs.nixlore.dev>
References: <541784@nixpkgs.nixlore.dev> <541784.rc3585534619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541784#discussion_r3586584623
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/update.sh b/pkgs/by-name/lo/losslesscut/update.sh
> @@ -0,0 +1,20 @@
> [...]
> +latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/mifi/lossless-cut/releases/latest | jq -r '.name')
> +
> +if [[ "$UPDATE_NIX_OLD_VERSION" == "$latestVersion" ]]; then
> +    echo "package is up-to-date"
> +    exit 0
> +fi
> +
> +nix-update "$UPDATE_NIX_PNAME" --version "$latestVersion" || true

I created that file from copying pieces from other ones.  Currently on nixpkgs there are 5 `update.sh` that include both `yarn-berry-fetcher missing-hashes` & `nix-update` strings and among them 4 of them use `|| true` at the end of `nix-update`. So I happened to pick one of those.

Now that you raise this up, I don't know whether that has a real purpose or happened to become the majority due to cargo culting. And the reason I didn't dissect the script in detail was because I feel like having to generate `missing-hashes.json` manually between 2 `nix-update` invocations was unfortunate and was hoping this could also be delegated to `nix-update`. So I was considering this script as temporary (https://github.com/Mic92/nix-update/pull/640), which I should probably mention in the PR description.

In any case, I can remove those if you prefer it that way.
