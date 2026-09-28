From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Mon, 28 Sep 2026 11:44:31 +0000
Message-ID: <562330.rc4121751724@nixpkgs.nixlore.dev>
In-Reply-To: <562330.patch.50b8a9f12151@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev> <562330.patch.50b8a9f12151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#discussion_r4121751724
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
> @@ -34,27 +34,41 @@ let
> [...]
> +      tag = finalAttrs.version;
> +      hash = "sha256-HVahdCVvLRqwLIZy2sCCvYCXOav6lqoXCs5bmVLr49E=";
> +      leaveDotGit = true;
> +      # for reference false is the default, setting it here to document upstream has an unused triton submodule that is ~500MB we don't want to download.
> +      fetchSubmodules = false;
> +      name = sourceRoot;
> +    })
> +    (fetchFromGitHub {

Choosing to pull a separate copy of `amd-aiter` to avoid tying the maintenance of `amd-aiter` and `aotriton` together. 

From the looks of it `amd-aiter` releases much more frequently than the ~lib dependency referenced in `aotriton`. Pulling in the source here rather than from `python3Packages.amd-aiter.src` more closely matches aiter as lib than pulling in (and binding upgrades with) w/e version of `amd-aiter` is currently being referenced in `python3Packages`.

[amd-aiter releases](https://github.com/ROCm/aiter/releases)
