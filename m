From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-ofi-nccl: init at 1.19.2
Date: Tue, 23 Jun 2026 11:55:11 +0000
Message-ID: <534262.rc3459494820@nixpkgs.nixlore.dev>
In-Reply-To: <534262.rc3454912541@nixpkgs.nixlore.dev>
References: <534262@nixpkgs.nixlore.dev> <534262.rc3454912541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534262#discussion_r3459494820
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ++ (with cudaPackages; [
> +    cuda_cudart
> +    nccl
> +  ]);
> +
> +  postPatch = ''
> +    patchShebangs m4
> +    echo "${finalAttrs.version}" > .release_version

@RossSmyth Thanks for the feedback. I think it makes sense to apply your change to make it clearer.
