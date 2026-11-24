From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monologue: init at 0.4.1
Date: Tue, 24 Nov 2026 18:22:54 +0000
Message-ID: <587620.rc4684609448@nixpkgs.nixlore.dev>
In-Reply-To: <587620.patch.1c7e9fddf25a@nixpkgs.nixlore.dev>
References: <587620@nixpkgs.nixlore.dev> <587620.patch.1c7e9fddf25a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587620#discussion_r4684609448
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monologue/package.nix b/pkgs/by-name/mo/monologue/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  qtWrapperArgs = [
> +    "--prefix"
> +    "PATH"
> +    ":"
> +    (lib.makeBinPath [ ffmpeg ])
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

doInstallCheck = true;
nativeInstallCheckInputs = [ versionCheckHook ];

(And adding versionCheckHook to the packages inputs)
