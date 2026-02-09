From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoscope: fix aarch64-linux eval
Date: Mon, 09 Feb 2026 03:48:45 +0000
Message-ID: <463877.rc2780454780@nixpkgs.nixlore.dev>
In-Reply-To: <463877.rc2551337896@nixpkgs.nixlore.dev>
References: <463877@nixpkgs.nixlore.dev> <463877.rc2551337896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463877#discussion_r2780454780
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
> @@ -257,6 +255,12 @@ python.pkgs.buildPythonApplication rec {
>        ])
>        # oggvideotools is broken on Darwin, please put it back when it will be fixed?
>        ++ lib.optionals stdenv.hostPlatform.isLinux [ oggvideotools ]
> +      # Causes an eval failure
> +      # See https://github.com/NixOS/nixpkgs/issues/463873
> +      ++ lib.optionals (stdenv.hostPlatform.system != "aarch64-linux") [

Done
