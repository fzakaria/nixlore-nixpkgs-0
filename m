From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: fix reproducibility of build timestamp leaking into output
Date: Mon, 22 Jun 2026 13:16:17 +0000
Message-ID: <531151.rc3452485415@nixpkgs.nixlore.dev>
In-Reply-To: <531151.rc3444442764@nixpkgs.nixlore.dev>
References: <531151@nixpkgs.nixlore.dev> <531151.rc3444442764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531151#discussion_r3452485415
X-GitHub-Login: purcell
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

I can see where you're both coming from and I'm personally happy with either, so it needn't stop someone merging this.

Fwiw, seeing the widespread use of `sponge` in nixpkgs, I'd probably use that pattern myself in future, as it does tidy this up type of snippet, particularly with a local var for the path being mutated. (Thanks for the point to that, @uninsane.)
