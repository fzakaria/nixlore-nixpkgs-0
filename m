From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change default Rocq packages' name prefix
Date: Wed, 15 Jul 2026 13:32:34 +0000
Message-ID: <541801.rc3587674889@nixpkgs.nixlore.dev>
In-Reply-To: <541801.patch.1b950b50bd4d@nixpkgs.nixlore.dev>
References: <541801@nixpkgs.nixlore.dev> <541801.patch.1b950b50bd4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541801#discussion_r3587674889
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rocq/default.nix b/pkgs/build-support/rocq/default.nix
> @@ -162,8 +162,15 @@ let
> [...]
> +  append-version =
> +    p: n:
> +    let
> +      rocqPackages' = rocqPackages // {
> +        rocq = rocqPackages.rocq-core;
> +      };
> +    in
> +    p + display-pkg n "" rocqPackages'.${n}.version + "-";

maybe something like
```nix
    let n' = if n == "rocq" then "rocq-core" else n; in
    p + display-pkg n "" rocqPackages.${n'}.version + "-";
```
would feel more natural (while doing the same thing)
