From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: move settings to a separate file
Date: Wed, 10 Jun 2026 19:57:52 +0000
Message-ID: <530490.rc3391143122@nixpkgs.nixlore.dev>
In-Reply-To: <530490.patch.e99b887ce87a@nixpkgs.nixlore.dev>
References: <530490@nixpkgs.nixlore.dev> <530490.patch.e99b887ce87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530490#discussion_r3391143122
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  programs.keep-sorted.enable = true;
> +
> +  # This uses nixfmt underneath, the default formatter for Nix code.
> +  # See https://github.com/NixOS/nixfmt
> +  programs.nixfmt = {
> +    enable = true;
> +    package = pkgs.nixfmt;

This is no longer needed; it's now the default.

This should be enough:

```nix
programs.nixfmt.enable = true;
```
