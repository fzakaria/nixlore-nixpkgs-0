From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsncd: add --version-regex to updateScript
Date: Thu, 28 May 2026 14:00:30 +0000
Message-ID: <525177.rc3318304274@nixpkgs.nixlore.dev>
In-Reply-To: <525177.rc3318295035@nixpkgs.nixlore.dev>
References: <525177@nixpkgs.nixlore.dev> <525177.rc3318295035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525177#discussion_r3318304274
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ns/nsncd/package.nix b/pkgs/by-name/ns/nsncd/package.nix
> @@ -56,6 +56,6 @@ rustPlatform.buildRustPackage {
>  
>    passthru = {
>      tests.nscd = nixosTests.nscd;
> -    updateScript = nix-update-script { };
> +    updateScript = nix-update-script { extraArgs = [ "--version-regex=^v([0-9][0-9.]+)$" ]; };

```suggestion
    updateScript = nix-update-script { extraArgs = [ "--version-regex=^v([0-9]+\.[0-9.]+)$" ]; };
```

Maybe even this if we're optimistic about this project's longevity :D
