From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curd: init at 2.0.2
Date: Fri, 24 Jul 2026 17:32:51 +0000
Message-ID: <545259.rc3647087733@nixpkgs.nixlore.dev>
In-Reply-To: <545259.patch.5c4c77e5d8fe@nixpkgs.nixlore.dev>
References: <545259@nixpkgs.nixlore.dev> <545259.patch.5c4c77e5d8fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545259#discussion_r3647087733
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curd/package.nix b/pkgs/by-name/cu/curd/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +        lib.makeBinPath [
> +          mpv
> +          rofi
> +          ueberzugpp
> +        ]
> +      }
> +  '';
> +

```suggestion

  passthru.tests = {
    version = testers.testVersion {
      package = curd;
      command = ''
        export HOME=$(mktemp -d)
        curd -v
      '';
    };
  };
  
```
It looks like there aren't any built-in tests, but this is a way to make sure that the resulting binary runs.  It's a little weird (i.e. not `checkInstall` with `versionCheckHook`) because `$HOME` has to exist and be writable, even for just querying the version.
