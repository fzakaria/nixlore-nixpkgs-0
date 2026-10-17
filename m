From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rea: init at 6.5.0
Date: Sat, 17 Oct 2026 17:27:58 +0000
Message-ID: <574658.rc4303726536@nixpkgs.nixlore.dev>
In-Reply-To: <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev> <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658#discussion_r4303726536
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      wrapProgram "$out/bin/rea" --prefix PATH : ${lib.makeBinPath [ procps ]}
> +      wrapProgram "$out/bin/rea-agents" --prefix PATH : ${lib.makeBinPath [ procps ]}
> +    '';
> +
> +    doInstallCheck = true;
> +    nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +    passthru.updateScript = ./update.sh;

`nix-update-script { }` can replace this: it follows the `rea-agents-*` tags and refreshes `version`, the src hash, and `npmDepsHash` in one run.

```suggestion
    passthru.updateScript = nix-update-script { };
```
