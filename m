From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Fri, 27 Mar 2026 14:30:33 +0000
Message-ID: <504118.rc3001344854@nixpkgs.nixlore.dev>
In-Reply-To: <504118.patch.491f91291474@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev> <504118.patch.491f91291474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#discussion_r3001344854
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metaphlan/package.nix b/pkgs/by-name/me/metaphlan/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "biobakery";
> +    repo = "MetaPhlAn";
> +    tag = finalAttrs.version;
> +    hash = "sha256-qvjC6jozhv1dz/9eC9kEU/3OHMystX0020EyzrP71eQ=";
> +  };
> +
> +  build-system = with python3Packages; [ setuptools ];

For PEP 517/`pyproject = true` builds, it’s typical to include `wheel` alongside `setuptools` in `build-system`. This improves compatibility with projects that expect wheel-building support during the build backend execution.
```suggestion
  build-system = with python3Packages; [ setuptools wheel ];
```
