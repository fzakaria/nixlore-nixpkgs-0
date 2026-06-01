From: "Ra77a3l3-jar" <Ra77a3l3-jar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgit: init at 1.1.3
Date: Mon, 01 Jun 2026 19:41:06 +0000
Message-ID: <518355.rc3336701501@nixpkgs.nixlore.dev>
In-Reply-To: <518355.rc3330546915@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev> <518355.rc3330546915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355#discussion_r3336701501
X-GitHub-Login: Ra77a3l3-jar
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

doInstallCheck = true cannot be applied as it would require to create the ~/.config/pkgit/config.toml since pkgit for some reason does not allow to run pkgit --version and pkgit --help if there is no config.toml
