From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: fix reproducibility of build timestamp leaking into output
Date: Mon, 22 Jun 2026 14:52:20 +0000
Message-ID: <531151.rc3453181904@nixpkgs.nixlore.dev>
In-Reply-To: <531151.rc3444442764@nixpkgs.nixlore.dev>
References: <531151@nixpkgs.nixlore.dev> <531151.rc3444442764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531151#discussion_r3453181904
X-GitHub-Login: RossSmyth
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

It is essentially just a style issue, and I do not see the point in pulling in another build dependency for a style issue. I do not really care for such reviews that don't really provide any real feedback and are just deciding what color the bikeshed should be. Do not comment on this again as I see it primarily as a waste of my time. 
https://www.chiark.greenend.org.uk/~sgtatham/quasiblog/code-review-antipatterns/
