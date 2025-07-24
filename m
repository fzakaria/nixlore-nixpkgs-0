From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prctl: init at 1.7
Date: Thu, 24 Jul 2025 11:22:22 +0000
Message-ID: <427837.rc2228233355@nixpkgs.nixlore.dev>
In-Reply-To: <427837.patch.b7308ccff6ab@nixpkgs.nixlore.dev>
References: <427837@nixpkgs.nixlore.dev> <427837.patch.b7308ccff6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427837#discussion_r2228233355
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prctl/package.nix b/pkgs/by-name/pr/prctl/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    # Correct option parsing,
> +    # cf. <https://github.com/hikerockies/prctl/pull/2>
> +    ./prctl-getopt.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace prctl.c \
> +      --replace-fail '"/bin/bash"' '"${bash}${bash.shellPath}"'

```suggestion
      --replace-fail '"/bin/bash"' '"${runtimeShell}"'
```
