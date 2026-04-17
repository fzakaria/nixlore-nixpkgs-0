From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitkraken: 11.6.0 -> 12.0.1
Date: Fri, 17 Apr 2026 14:39:16 +0000
Message-ID: <509534.rc3101108981@nixpkgs.nixlore.dev>
In-Reply-To: <509534.rc3101057413@nixpkgs.nixlore.dev>
References: <509534@nixpkgs.nixlore.dev> <509534.rc3101057413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509534#discussion_r3101108981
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

If we want to be "smart" (emphasis on the quotes here) about it, and somewhat future-proof, we could do something like this instead:

```nix
      pushd $out/share/${pname}/resources/app.asar.unpacked/node_modules/@axosoft/nodegit/build/Release
      oldlib=$(find . -iname 'nodegit*ubuntu*.node' | grep -v ssl)
      finalname=$(basename "$oldlib")
      rm -f $oldlib
      mv nodegit*ubuntu* $finalname
      chmod 755 $finalname
      popd
```

But in any case, this is still fragile and I'd prefer to keep the derivation straightforward (it's already kinda complex).
