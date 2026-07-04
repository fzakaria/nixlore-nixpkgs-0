From: "rpqt" <rpqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ios: 1.0.207 -> 1.2.0
Date: Sat, 04 Jul 2026 10:25:49 +0000
Message-ID: <538053.rc3522988446@nixpkgs.nixlore.dev>
In-Reply-To: <538053.patch.af72018c463b@nixpkgs.nixlore.dev>
References: <538053@nixpkgs.nixlore.dev> <538053.patch.af72018c463b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538053#discussion_r3522988446
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-ios/package.nix b/pkgs/by-name/go/go-ios/package.nix
> @@ -7,33 +7,42 @@
> [...]
>    excludedPackages = [
>      "restapi"
> +    "test/e2e"
>    ];
>  
> -  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> +  ldflags = [
> +    "-X main.version=${version}"

```suggestion
    "-X main.version=${finalAttrs.version}"
```
