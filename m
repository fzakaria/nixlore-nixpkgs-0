From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: add updateScript
Date: Fri, 27 Nov 2026 15:03:00 +0000
Message-ID: <593979.rc4720920094@nixpkgs.nixlore.dev>
In-Reply-To: <593979.rc4719842829@nixpkgs.nixlore.dev>
References: <593979@nixpkgs.nixlore.dev> <593979.rc4719842829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593979#discussion_r4720920094
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prosody/update.sh b/pkgs/by-name/pr/prosody/update.sh
> @@ -0,0 +1,23 @@
> [...]
> +fi
> +
> +update-source-version prosody "$version"
> +
> +oldRev=$(nix-instantiate --eval -A prosody.drvAttrs.communityModules.rev | tr -d '"')
> +rev=$(hg identify -r default https://hg.prosody.im/prosody-modules)
> +if [[ "$rev" != "$oldRev" ]]; then
> +  update-source-version prosody --ignore-same-version \

It seems like no: If prosody has a new version but the community modules don't, omitting the check gives me this error:
```bash
$ nix-shell maintainers/scripts/update.nix --arg commit false --argstr package prosody

Going to be running update for following packages:
 - prosody-13.0.7

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - prosody-13.0.7: UPDATING ...
 - prosody-13.0.7: ERROR

--- SHOWING ERROR LOG FOR prosody-13.0.7 ----------------------

update-source-version: error: Failed to replace source revision '493849d17e9a' to '493849d17e9a' in 'prosody'!


--- SHOWING ERROR LOG FOR prosody-13.0.7 ----------------------
The update script for prosody-13.0.7 failed with exit code 1
```

I think "revs" and "versions" are not the same thing for `update-source-version`.
