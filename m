From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Wed, 01 Apr 2026 06:10:45 +0000
Message-ID: <497465.rc3019986927@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3019986927
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,235 @@
> [...]
> +      do
> +        replacePackageVersion "$packageJson"
> +      done
> +
> +      substituteInPlace apps/desktop/src/main.ts \
> +        --replace-fail '    Path.join(process.resourcesPath, "resources", fileName),' \
> +          '    Path.join(ROOT_DIR, "apps", "desktop", "prod-resources", fileName),
> +      Path.join(process.resourcesPath, "resources", fileName),'

Is the spaces in the beginning of the string needed here?  Both strings start with `    `.
