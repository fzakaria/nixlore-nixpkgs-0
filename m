From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabridgectl: patch to fix 'yabridgectl set'
Date: Wed, 22 Apr 2026 23:02:55 +0000
Message-ID: <507687.rc3127339694@nixpkgs.nixlore.dev>
In-Reply-To: <507687.patch.62eb6fd79d0a@nixpkgs.nixlore.dev>
References: <507687@nixpkgs.nixlore.dev> <507687.patch.62eb6fd79d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507687#discussion_r3127339694
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yabridgectl/package.nix b/pkgs/by-name/ya/yabridgectl/package.nix
> @@ -21,6 +22,11 @@ rustPlatform.buildRustPackage {
>  
>      # Dependencies are hardcoded in yabridge, so the check is unnecessary and likely incorrect
>      ./remove-dependency-verification.patch
> +
> +    (fetchpatch {
> +      url = "https://github.com/robbert-vdh/yabridge/commit/5151f1c447ba5d0f96d4f27931a0a6582cbf511f.patch";
> +      sha256 = "sha256-hn4biAxcWewSkx2PlQKWCJWJJ1cJ3KBcRAsL3WRd8hE=";
> +    })

A description should be included with patches, and `hash` is preferred over `sha256`:

```suggestion
    # Fix not being able to change path with `yabridgectl set`
    (fetchpatch {
      url = "https://github.com/robbert-vdh/yabridge/commit/5151f1c447ba5d0f96d4f27931a0a6582cbf511f.patch";
      hash = "sha256-hn4biAxcWewSkx2PlQKWCJWJJ1cJ3KBcRAsL3WRd8hE=";
    })
```
