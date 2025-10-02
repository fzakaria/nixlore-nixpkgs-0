From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 2.0.3-19876
Date: Thu, 02 Oct 2025 11:33:15 +0000
Message-ID: <441982.rc2398445354@nixpkgs.nixlore.dev>
In-Reply-To: <441982.rc2373114109@nixpkgs.nixlore.dev>
References: <441982@nixpkgs.nixlore.dev> <441982.rc2373114109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441982#discussion_r2398445354
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    mkdir -p "$out/bin"
> +    for bindir in bin xbin; do
> +      for binary in "$out/Applications/OrbStack.app/Contents/MacOS/$bindir"/*; do
> +        if [[ -f "$binary" ]]; then
> +          ln -s "$binary" "$out/bin/$(basename "$binary")"
> +        fi
> +      done
> +    done

@SuperSandro2000 do you mean explicitly link them, instead of using a loop? E.g. like this:
```
ln -s $out/Applications/OrbStack.app/Contents/MacOS/bin/orb /bin/orb
ln -s $out/Applications/OrbStack.app/Contents/MacOS/bin/orbctl /bin/orbctl
ln -s $out/Applications/OrbStack.app/Contents/MacOS/xbin/docker /bin/docker
ln -s $out/Applications/OrbStack.app/Contents/MacOS/xbin/docker-buildx /bin/docker-buildx
ln -s $out/Applications/OrbStack.app/Contents/MacOS/xbin/docker-compose /bin/docker-compose
ln -s $out/Applications/OrbStack.app/Contents/MacOS/xbin/docker-credential-osxkeychain /bin/docker-credential-osxkeychain
ln -s $out/Applications/OrbStack.app/Contents/MacOS/xbin/kubectl /bin/kubectl
```
?
