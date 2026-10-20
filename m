From: "radwire" <radwire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-cli: init at 22.2.3
Date: Tue, 20 Oct 2026 23:28:45 +0000
Message-ID: <574067.rc4331421707@nixpkgs.nixlore.dev>
In-Reply-To: <574067.rc4330958434@nixpkgs.nixlore.dev>
References: <574067@nixpkgs.nixlore.dev> <574067.rc4330958434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574067#discussion_r4331421707
X-GitHub-Login: radwire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-cli/package.nix b/pkgs/by-name/an/angular-cli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/ng --suffix PATH : ${lib.makeBinPath [ git ]}

yea it throws an error when i leave git out, and i remember `ng new` running git init or something.
