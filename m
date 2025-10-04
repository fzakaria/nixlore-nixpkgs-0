From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] civicrm: init at 6.7.0
Date: Sat, 04 Oct 2025 21:08:47 +0000
Message-ID: <448618.rc2404169613@nixpkgs.nixlore.dev>
In-Reply-To: <448618.patch.c428c820854b@nixpkgs.nixlore.dev>
References: <448618@nixpkgs.nixlore.dev> <448618.patch.c428c820854b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448618#discussion_r2404169613
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cv/cv/package.nix b/pkgs/by-name/cv/cv/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    phases = [ "installPhase" ];
> +    installPhase = ''
> +      cp -ra $src $out
> +    '';
> +  };
> +in
> +(writeShellScriptBin "cv" ''
> +  ${php}/bin/php ${phar} $@

```suggestion
  ${lib.getExe php} ${phar} $@
```
