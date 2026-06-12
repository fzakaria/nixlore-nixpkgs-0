From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Fri, 12 Jun 2026 23:51:29 +0000
Message-ID: <492436.rc3406817863@nixpkgs.nixlore.dev>
In-Reply-To: <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3406817863
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/update.sh b/pkgs/by-name/au/authentik/update.sh
> @@ -0,0 +1,190 @@
> [...]
> +fi
> +clientgoTag="v$clientgoVersion"
> +
> +prevAuthentikVersion=
> +prevClientgoVersion=
> +if [[ -f "$json" ]]; then
> +  prevAuthentikVersion="$(jq -r .authentik.version "$json" || :)"
> +  prevClientgoVersion="$(jq -r .clientgo.version "$json" || :)"

Is there any conceivable case in which processing *should* continue if these subcommands fail?
If this fails due to a *jq* failing to execute for instance, I'd say this should err out instead of continuing.

The only case I can think of for this to validly err is when the field access fails, which can be handled in *jq* itself using `.authentik.version // ""` to return an empty string (similar to how the variable was initialised).
Using `|| :` or the more readable `|| true` should be used sparingly.
This applies to many other bits in the update script.
