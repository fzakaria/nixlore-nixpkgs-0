From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-groovy-lint: init at 17.0.5
Date: Sat, 13 Jun 2026 10:34:01 +0000
Message-ID: <531136.rc3407831564@nixpkgs.nixlore.dev>
In-Reply-To: <531136.rc3407309395@nixpkgs.nixlore.dev>
References: <531136@nixpkgs.nixlore.dev> <531136.rc3407309395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531136#discussion_r3407831564
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npm-groovy-lint/package.nix b/pkgs/by-name/np/npm-groovy-lint/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/npm-groovy-lint \
> +      --prefix PATH : ${lib.makeBinPath [ jdk ]}

Thanks, I missed that one, done!
