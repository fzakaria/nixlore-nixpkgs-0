From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgit: init at 1.1.3
Date: Sun, 31 May 2026 16:15:57 +0000
Message-ID: <518355.rc3330546915@nixpkgs.nixlore.dev>
In-Reply-To: <518355.patch.a103ad9dd8b2@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev> <518355.patch.a103ad9dd8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355#discussion_r3330546915
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgit/package.nix b/pkgs/by-name/pk/pkgit/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/pkgit \
> +      --prefix PATH : ${lib.makeBinPath [ git ]}
> +  '';
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ versionCheckHook ];

```suggestion
  doInstallCheck = true;

  nativeInstallCheckInputs = [ versionCheckHook ];
```
I made an error. `versionCheckHook` should be during the install phase and not the check phase. See https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
