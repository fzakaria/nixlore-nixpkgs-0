From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-buildpackage: 0.9.39 -> 0.9.43
Date: Tue, 10 Nov 2026 14:06:55 +0000
Message-ID: <582747.rc4525815119@nixpkgs.nixlore.dev>
In-Reply-To: <582747.patch.afca8f5d569b@nixpkgs.nixlore.dev>
References: <582747@nixpkgs.nixlore.dev> <582747.patch.afca8f5d569b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582747#discussion_r4525815119
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-buildpackage/package.nix b/pkgs/by-name/gi/git-buildpackage/package.nix
> @@ -8,30 +8,39 @@
> [...]
> +    substituteInPlace gbp/command_wrappers.py gbp/deb/changelog.py \
> +      --replace-fail "/bin/true" "${lib.getExe' coreutils "true"}"
> +
> +    substituteInPlace gbp/deb/__init__.py \
> +      --replace-fail "/usr/bin/dpkg" "${lib.getExe dpkg}"
> +
> +    substituteInPlace tests/test_12_deb.py \
> +      --replace-fail "/tmp" "/build"

perhaps
```suggestion
      --replace-fail "/tmp" "$(mktemp -d)"
```

which also works in a nix-shell
