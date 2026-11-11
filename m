From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-ofi-nccl: 1.21.1 -> 1.22.0
Date: Wed, 11 Nov 2026 14:57:44 +0000
Message-ID: <579809.rc4539444575@nixpkgs.nixlore.dev>
In-Reply-To: <579809.rc4535910466@nixpkgs.nixlore.dev>
References: <579809@nixpkgs.nixlore.dev> <579809.rc4535910466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579809#discussion_r4539444575
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
> @@ -58,14 +49,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      description = "This is a plugin which lets EC2 developers use libfabric as network provider while running NCCL applications";
>      homepage = "https://github.com/aws/aws-ofi-nccl";
>      changelog = "https://github.com/aws/aws-ofi-nccl/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ jlesquembre ];
> -    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [
> +      _81reap

I don't think this is the correct way to do this. without the `_` my name resolves to `reap` not `81reap`

```bash
$ nix-instantiate --parse -E '[ 81reap ]'
error: undefined variable 'reap'
       at «string»:1:5:
            1| [ 81reap ]
             |     ^

$ nix-instantiate --parse -E '[ _81reap ]'
error: undefined variable '_81reap'
       at «string»:1:3:
            1| [ _81reap ]
             |   ^
```

this is also the pattern I see other folks use when their name starts with numbers as well :: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+lib.maintainers%3B+%5B+++++++_&type=code
