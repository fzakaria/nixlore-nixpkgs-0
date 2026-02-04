From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Wed, 04 Feb 2026 17:34:00 +0000
Message-ID: <486972.rc2765171219@nixpkgs.nixlore.dev>
In-Reply-To: <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev> <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#discussion_r2765171219
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracearr/package.nix b/pkgs/by-name/tr/tracearr/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-KE/kMB620+Eksq21uaqzEeoQVIlJN2cEEkJVh9/ccBE=";
> +  };
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    pnpm = pnpm_9;
> +    fetcherVersion = 1;

is there a reason why you are using `fetcherVersion = 1`? This is the nixpkgs fetcher version, not the pnpm fetch. Since this is a greenfield package setting it to the latest should be fine. 
```suggestion
    fetcherVersion = 3;
```
