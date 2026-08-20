From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/nvidia: Clean and fix NVIDIA module parameters example
Date: Thu, 20 Aug 2026 21:35:17 +0000
Message-ID: <554389.rc3825536530@nixpkgs.nixlore.dev>
In-Reply-To: <554389.patch.13c071ddd6e5@nixpkgs.nixlore.dev>
References: <554389@nixpkgs.nixlore.dev> <554389.patch.13c071ddd6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554389#discussion_r3825536530
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -386,14 +386,12 @@ in
>        moduleParams = lib.mkOption {
>          type = lib.types.attrsOf (lib.types.attrsOf lib.types.raw);
>          default = { };
> -        example = ''

Seems like the primary cause is a missing `lib.literalExpression`, but the proposed fix should work as well.
