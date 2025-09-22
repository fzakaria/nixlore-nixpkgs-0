From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 22 Sep 2025 14:01:56 +0000
Message-ID: <441728.rc2368572834@nixpkgs.nixlore.dev>
In-Reply-To: <441728.patch.88ff1cfbec14@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.patch.88ff1cfbec14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2368572834
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -27,8 +27,30 @@
> [...]
> +  python,
> +  fetchFromGitHub,
> +  stdenv,
>  }:
>  
> +let
> +  # Test files are absent from the PyPI package, so we fetch them separately.
> +  testSrc = fetchFromGitHub {

Why not fetch `src` from git in the first place? The comment says something about "tags not matching", but at a glance I see no issue:
https://github.com/user-attachments/assets/bd760fd5-e3f6-47cb-bd78-a3498ce4fc93
