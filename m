From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Sat, 11 Apr 2026 18:56:03 +0000
Message-ID: <428742.rc3068434185@nixpkgs.nixlore.dev>
In-Reply-To: <428742.rc3066749636@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.rc3066749636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r3068434185
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,108 +1,200 @@
> [...]
> -    systemdLibs
> -  ];
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      ''^release-(\d\.\d\.\d)$''
> +    ];
> +  };

Well at least `--custom-dep` is documented in the repo README. Mic92 just went "nah people'd figure out" and did not put it in `--help`.
