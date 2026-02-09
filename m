From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-scheduler-hook: init at 0.4.0
Date: Mon, 09 Feb 2026 02:31:37 +0000
Message-ID: <471136.rc2780327273@nixpkgs.nixlore.dev>
In-Reply-To: <471136.rc2780301786@nixpkgs.nixlore.dev>
References: <471136@nixpkgs.nixlore.dev> <471136.rc2780301786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471136#discussion_r2780327273
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpbs/package.nix b/pkgs/by-name/op/openpbs/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    for file in pbs_dedicated pbs_holidays pbs_resource_group pbs_sched_config; do
> +        cp src/scheduler/$file $out/etc/
> +    done
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace $out/libexec/pbs_habitat --replace-fail /bin/ls ls
> +    ${findutils}/bin/find $out/bin/ $out/sbin/ $out/libexec/ $out/lib/ -type f -exec file "{}" + |

I don't think that will work, OpenPBS doesn't have a 'mainProgram', and I'm also targeting the shared libraries.
