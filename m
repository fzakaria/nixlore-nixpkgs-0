From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packaged SGLauncher and SGNotes from SGDE project(second try reforking the repo)
Date: Mon, 27 Oct 2025 15:36:41 +0000
Message-ID: <456028.rc2466154068@nixpkgs.nixlore.dev>
In-Reply-To: <456028.patch.45bccd7ab5f9@nixpkgs.nixlore.dev>
References: <456028@nixpkgs.nixlore.dev> <456028.patch.45bccd7ab5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456028#discussion_r2466154068
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cd src
> +    ${pkgs.gnumake}/bin/make sglauncher SHELL=${pkgs.bash}/bin/bash
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp sglauncher $out/bin
> +  '';

the source already provides a good enough install target: https://codeberg.org/ItsZariep/SGLauncher/src/tag/1.1/src/Makefile#L48-L57

instead, you could just override PREFIX:
```suggestion
  installFlags = [
    "PREFIX=$(out)"
  ];
```
(parens here is a Make's variable substitution, not Bash's command execution)
