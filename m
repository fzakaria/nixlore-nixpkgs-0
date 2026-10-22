From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rauthy: 0.36.2 -> 0.37.1
Date: Thu, 22 Oct 2026 21:39:09 +0000
Message-ID: <562580.rc4353816807@nixpkgs.nixlore.dev>
In-Reply-To: <562580.patch.43f4b34b4150@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev> <562580.patch.43f4b34b4150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580#discussion_r4353816807
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -53,6 +60,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pushd "$npmRoot"
>      npm run build
>      popd
> +
> +    # The release build embeds this dataset. Bootstrap the upstream prep tool
> +    # in debug mode and transform the pinned blob without network access.

```suggestion
    # This is embedded in the release binary, so we build it from the fetched blob.
```
