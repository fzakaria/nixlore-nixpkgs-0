From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-scheduler-hook: init at 0.4.0
Date: Mon, 09 Feb 2026 02:16:02 +0000
Message-ID: <471136.rc2780301246@nixpkgs.nixlore.dev>
In-Reply-To: <471136.patch.477b964c2544@nixpkgs.nixlore.dev>
References: <471136@nixpkgs.nixlore.dev> <471136.patch.477b964c2544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471136#discussion_r2780301246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpbs/package.nix b/pkgs/by-name/op/openpbs/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    substituteInPlace $out/libexec/pbs_habitat --replace-fail /bin/ls ls
> +    ${findutils}/bin/find $out/bin/ $out/sbin/ $out/libexec/ $out/lib/ -type f -exec file "{}" + |
> +      ${gawk}/bin/awk -F: '/ELF/ {print $1}' |
> +      xargs patchelf --add-needed libmunge.so --add-rpath ${munge}/lib
> +  '';
> +
> +  meta = {
> +    description = "An HPC workload manager and job scheduler for desktops, clusters, and clouds.";

```suggestion
    description = "HPC workload manager and job scheduler for desktops, clusters, and clouds";
```
