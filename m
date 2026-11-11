From: "gegnep" <gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Wed, 11 Nov 2026 19:56:49 +0000
Message-ID: <519608.rc4542633578@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4542633578
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-C3BFeU7UsQYsj+LYg+crzvyoQs7X1VR2ETcjy+e7/A0=";
> +  };
> +  postUnpack = ''
> +    cp -r ${social-src} "$(dirname "$sourceRoot")/grimoire-social"
> +    chmod -R u+w "$(dirname "$sourceRoot")/grimoire-social" "$sourceRoot"
> +  '';
> +

@SuperSandro2000 suggestion to check upstream `grimoire-social` rev against `social-src.rev`. build fails on mismatch. drafted via opus 5.5 in web chat, tested myself against the current PR in a local checkout and verified both cases. output was as expected.

```suggestion

  postPatch = ''
    lockedRev=$(jq -r '.nodes."grimoire-social".locked.rev' flake.lock)
    if [[ "$lockedRev" != "${social-src.rev}" ]]; then
      echo "grimoire-social pinned to ${social-src.rev}, upstream flake.lock wants $lockedRev"
      exit 1
    fi
  '';

```
