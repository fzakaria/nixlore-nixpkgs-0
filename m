From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Sat, 15 Aug 2026 19:07:44 +0000
Message-ID: <552774.rc3790053643@nixpkgs.nixlore.dev>
In-Reply-To: <552774.patch.de829fca8c2e@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev> <552774.patch.de829fca8c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#discussion_r3790053643
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -324,6 +324,24 @@ let
>          ''
>      )}
>  
> +    echo "Starting virtiofs daemons..."
> +    NIX_VIRTIOFS_DIR=$(mktemp -d)
> +    ${lib.concatStringsSep "\n" (

```suggestion
    ${lib.concatLines (
```
