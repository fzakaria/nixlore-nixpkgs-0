From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Sat, 11 Apr 2026 19:00:15 +0000
Message-ID: <428742.rc3068438450@nixpkgs.nixlore.dev>
In-Reply-To: <428742.rc3066749636@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.rc3066749636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r3068438450
X-GitHub-Login: dtomvan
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

Well, I used to think `electron.dist` had to match electron versions mentioned in `package.json`. But I guess that isn't true since we're not even using the dist anymore and just only using electron as the wrapper... Let's try that.
