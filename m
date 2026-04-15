From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Wed, 15 Apr 2026 07:43:05 +0000
Message-ID: <502829.rc3084782279@nixpkgs.nixlore.dev>
In-Reply-To: <502829.rc3082369447@nixpkgs.nixlore.dev>
References: <502829@nixpkgs.nixlore.dev> <502829.rc3082369447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502829#discussion_r3084782279
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdlog/package.nix b/pkgs/by-name/ne/nerdlog/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "-skip"
> +    "^TestE2E"
> +  ];
> +
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/nerdlog";
> +  versionCheckProgramArg = "--version";
> +  versionCheckKeepEnvironment = [ "HOME" ];

> `versionCheckProgramArg` is necessary because the `--help` flag doesn't contain the version string (except in the nix store path, which does not seem like the thing we should be testing against)

Not true anymore after #https://github.com/NixOS/nixpkgs/pull/463218 was merged.

> `versionCheckKeepEnvironment` is necessary, otherwise nerdlog will fail with `Error getting home dir: $HOME is not defined`

Could you please comment this in the source?
