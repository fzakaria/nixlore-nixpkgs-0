From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at 1.1.4
Date: Fri, 31 Jul 2026 20:33:03 +0000
Message-ID: <516412.rc3693204347@nixpkgs.nixlore.dev>
In-Reply-To: <516412.patch.5e51996eaa2f@nixpkgs.nixlore.dev>
References: <516412@nixpkgs.nixlore.dev> <516412.patch.5e51996eaa2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516412#discussion_r3693204347
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  installPhase = ''
> +    install -D sshp $out/bin/sshp
> +    installManPage man/sshp.1
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -D sshp "$out/bin/sshp"
    installManPage man/sshp.1
    runHook postInstall
  '';
```
