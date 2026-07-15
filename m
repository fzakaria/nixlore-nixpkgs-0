From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change default Rocq packages' name prefix
Date: Wed, 15 Jul 2026 19:44:26 +0000
Message-ID: <541801.rc3590274680@nixpkgs.nixlore.dev>
In-Reply-To: <541801.rc3587674889@nixpkgs.nixlore.dev>
References: <541801@nixpkgs.nixlore.dev> <541801.rc3587674889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541801#discussion_r3590274680
X-GitHub-Login: Zimmi48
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

Good suggestion, I've applied it and went one step further.
