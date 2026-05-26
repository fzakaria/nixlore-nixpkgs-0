From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprmoncfg: init at 1.7.0
Date: Tue, 26 May 2026 18:36:00 +0000
Message-ID: <524473.rc3306036610@nixpkgs.nixlore.dev>
In-Reply-To: <524473.patch.060236fbb043@nixpkgs.nixlore.dev>
References: <524473@nixpkgs.nixlore.dev> <524473.patch.060236fbb043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473#discussion_r3306036610
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprmoncfg/package.nix b/pkgs/by-name/hy/hyprmoncfg/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    substituteInPlace packaging/systemd/hyprmoncfgd.service \
> +      --replace-fail /usr/bin/hyprmoncfgd $out/bin/hyprmoncfgd
> +    install -Dm644 packaging/systemd/hyprmoncfgd.service \
> +      $out/share/systemd/user/hyprmoncfgd.service
> +
> +    runHook postInstall
> +  '';
> +

```suggestion
doCheck = true;

nativeCheckInputs = [ versionCheckHook ];
```

Checks would be nice. This just checks if `program --version` and the version coincide.
Just don't forget to add versionCheckHook as an input.
