From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp3Plugins.gimp-xsanecli: init at d4fa7e8afc
Date: Tue, 17 Feb 2026 20:42:00 +0000
Message-ID: <433427.rc2818988699@nixpkgs.nixlore.dev>
In-Reply-To: <433427.patch.50295446619f@nixpkgs.nixlore.dev>
References: <433427@nixpkgs.nixlore.dev> <433427.patch.50295446619f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433427#discussion_r2818988699
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -215,6 +215,28 @@ lib.makeScope pkgs.newScope (
> [...]
> +      src = builtins.fetchTarball {
> +        url = "https://yingtongli.me/git/gimp-xsanecli/archive/d4fa7e8afcc5a86e00263d4d71e2279cf295ec02.tar.gz";
> +        sha256 = "sha256:0zjslf63vhs1yl8qpc9103ifb11flpdh9cnn5nm8d5rnkgkjrj4j";
> +      };
> +
> +      installPhase = ''
> +        mkdir -p $out/${gimp.targetPluginDir}/${pname};
> +        cp ${src}/* $out/${gimp.targetPluginDir}/${pname};

You must run pre- and postInstall hooks in this phase. Also, can't we use `installPlugin`?

```suggestion
        runHook preInstall
        mkdir -p $out/${gimp.targetPluginDir}/${pname};
        cp ${src}/* $out/${gimp.targetPluginDir}/${pname};
        runHook postInstall
```
