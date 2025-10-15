From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook: add dep nfs-utils
Date: Wed, 15 Oct 2025 04:55:19 +0000
Message-ID: <452098.rc2431118071@nixpkgs.nixlore.dev>
In-Reply-To: <452098.patch.db44bc8cd41d@nixpkgs.nixlore.dev>
References: <452098@nixpkgs.nixlore.dev> <452098.patch.db44bc8cd41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452098#discussion_r2431118071
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
> @@ -4,7 +4,12 @@
>    rustPlatform,
>    fetchFromGitHub,
>    installShellFiles,
> +  nfs-utils ? null, # macOS doesn't need this
> +  makeWrapper,
>  }:
> +let
> +  isLinux = stdenv.hostPlatform.isLinux;

```suggestion
  inherit (stdenv.hostPlatform) isLinux;
```
