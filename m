From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pspy: init at 1.2.1
Date: Sat, 29 Nov 2025 07:45:37 +0000
Message-ID: <465624.rc2572867973@nixpkgs.nixlore.dev>
In-Reply-To: <465624.patch.073fdaefcad8@nixpkgs.nixlore.dev>
References: <465624@nixpkgs.nixlore.dev> <465624.patch.073fdaefcad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465624#discussion_r2572867973
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pspy/package.nix b/pkgs/by-name/ps/pspy/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  env.CGO_ENABLED = "0";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"

I'm thinking, there should be a way to add this :
`-X main.commit=${BUILD_SHA}` (from : https://github.com/DominicBreuker/pspy/blob/f9e6a1590a4312b9faa093d8dc84e19567977a6d/Makefile#L54)

The `BUILD_SHA` variable is a SHA1 hash of the HEAD commit that was used to build the binary, it is defined here : https://github.com/DominicBreuker/pspy/blob/f9e6a1590a4312b9faa093d8dc84e19567977a6d/Makefile#L13

`BUILD_SHA` is the output of :
```bash 
git rev-parse HEAD || echo "unknown"
```
Seems to be from the output of a `git` command during upstream's build process.

We could maybe reuse the pin hash (but there may be a better way I'm not thinking of right now), but there is definitely some conversion to be done (from the `SRI hash` of type sha256 to `SHA1`).

In order to propagate the Commit SHA in the version string when starting `pspy`.

Looking into other packages, I've seen, I believe a fitting solution would be :
https://github.com/user-attachments/assets/f1cae482-15b8-4813-95da-81178538a441
