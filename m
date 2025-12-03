From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-gtr: init at 2.0.0
Date: Wed, 03 Dec 2025 01:17:38 +0000
Message-ID: <466343.rc2583302637@nixpkgs.nixlore.dev>
In-Reply-To: <466343.patch.1db9db732696@nixpkgs.nixlore.dev>
References: <466343@nixpkgs.nixlore.dev> <466343.patch.1db9db732696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466343#discussion_r2583302637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gtr/package.nix b/pkgs/by-name/gi/git-gtr/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    patchShebangs $out/bin
> +    patchShebangs $out/lib/git-gtr
> +
> +    # Wrap scripts to ensure git is in PATH
> +    wrapProgram $out/bin/gtr \
> +      --prefix PATH : ${lib.makeBinPath [ git ]}
> +    wrapProgram $out/bin/git-gtr \
> +      --prefix PATH : ${lib.makeBinPath [ git ]}

```suggestion
    patchShebangs $out/bin $out/lib/git-gtr

    wrapProgram $out/bin/gtr \
      --prefix PATH : ${lib.makeBinPath [ git ]}
    wrapProgram $out/bin/git-gtr \
      --prefix PATH : ${lib.makeBinPath [ git ]}
```
