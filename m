From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 14 Apr 2026 22:11:44 +0000
Message-ID: <497465.rc3082792329@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3082792329
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,255 @@
> [...]
> +      done
> +
> +      printf -v resourcePathSearch '%s\n%s' \
> +        'Path.join(__dirname, "../prod-resources", fileName),' \
> +        '    Path.join(process.resourcesPath, "resources", fileName),'
> +      printf -v resourcePathReplacement '%s\n%s\n%s' \
> +        'Path.join(__dirname, "../prod-resources", fileName),' \
> +        '    Path.join(ROOT_DIR, "apps", "desktop", "prod-resources", fileName),' \

`__dirname` is `$out/libexec/t3code/apps/desktop/dist-electron` and `ROOT_DIR` is `$out/libexec/t3code`. So after the patch, the first and second candidates are the same - `$out/libexec/t3code/apps/desktop/prod-resources`. This patch doesn't do anything, please remove it
