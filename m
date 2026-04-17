From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitkraken: 11.6.0 -> 12.0.1
Date: Fri, 17 Apr 2026 14:31:05 +0000
Message-ID: <509534.rc3101057413@nixpkgs.nixlore.dev>
In-Reply-To: <509534.patch.c71bad54fef2@nixpkgs.nixlore.dev>
References: <509534@nixpkgs.nixlore.dev> <509534.patch.c71bad54fef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509534#discussion_r3101057413
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
> @@ -207,9 +207,13 @@ let
> [...]
> -      chmod 755 nodegit-ubuntu-20.node
> +      nodegitBinary=nodegit-ubuntu-20
> +      if [ -e nodegit-x64-ubuntu-20.node ]; then
> +        nodegitBinary=nodegit-x64-ubuntu-20
> +      fi
> +      mv $nodegitBinary.node $nodegitBinary-ssl-1.1.1.node
> +      mv $nodegitBinary-ssl-static.node $nodegitBinary.node
> +      chmod 755 $nodegitBinary.node

I feel this is overkill since the only change is they added `x64` in the name of the nodegit library.

IMO, simply doing what we previously did, with the new name, should be enough:

```nix
      mv nodegit-x64-ubuntu-20.node nodegit-x64-ubuntu-20-ssl-1.1.1.node
      mv nodegit-x64-ubuntu-20-ssl-static.node nodegit-x64-ubuntu-20.node
```

Here we are only moving files around to use the nodegit library with bundled SSL.
