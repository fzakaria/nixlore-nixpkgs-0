From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: fix reproducibility of build timestamp leaking into output
Date: Fri, 19 Jun 2026 20:48:10 +0000
Message-ID: <531151.rc3444511853@nixpkgs.nixlore.dev>
In-Reply-To: <531151.rc3444442764@nixpkgs.nixlore.dev>
References: <531151@nixpkgs.nixlore.dev> <531151.rc3444442764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531151#discussion_r3444511853
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin/package.nix b/pkgs/by-name/je/jellyfin/package.nix
> @@ -44,6 +49,17 @@ buildDotnetModule (finalAttrs: {
> [...]
> +  postFixup = ''
> +    timestamp="$(TZ=GMT date -d "@$SOURCE_DATE_EPOCH" '+%a, %d %b %Y %X GMT')"
> +
> +    cat "$out/lib/jellyfin/jellyfin.staticwebassets.endpoints.json" \
> +      | jq --arg timestamp "$timestamp" '.Endpoints[].ResponseHeaders[] |= if (.Name == "Last-Modified") then .Value = $timestamp else . end' \
> +      > jellyfin.staticwebassets.endpoints.json.new
> +
> +    mv "jellyfin.staticwebassets.endpoints.json.new" "$out/lib/jellyfin/jellyfin.staticwebassets.endpoints.json"

i didn't suggest to remove jq. there are 63 packages using `sponge`, and -- eyeballing -- somewhere between 1/2 to 2/3 of the users are `jq <file> | sponge <file>`. it's not exactly novel or out of place.

but if you don't want to learn basic shell utilities, that's your choice. i'll unsubscribe and let someone else do the merging either way so as not to coerce a norm here.
