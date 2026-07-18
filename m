From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sat, 18 Jul 2026 20:14:45 +0000
Message-ID: <543239.rc3609116300@nixpkgs.nixlore.dev>
In-Reply-To: <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3609116300
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cargo run --release -- --init=plain.tex
> +    cargo run --release -- --init=latex.ltx
> +  '';
> +
> +  postInstall = ''
> +    install -d "$out"/share/latexml-oxide/resources/dumps
> +    install -t "$out"/share/latexml-oxide/resources/dumps resources/dumps/*.txt
> +  '';

```suggestion
  '';
  
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
```
If we're not doing the package tests by default, we can use this to make sure the resulting executable is at least *running*.
