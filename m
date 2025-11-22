From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoscope: fix aarch64-linux eval
Date: Sat, 22 Nov 2025 00:09:09 +0000
Message-ID: <463877.rc2551344343@nixpkgs.nixlore.dev>
In-Reply-To: <463877.rc2551337896@nixpkgs.nixlore.dev>
References: <463877@nixpkgs.nixlore.dev> <463877.rc2551337896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463877#discussion_r2551344343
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

> String comparisons with systems don't work consistently.

I thought it was config which doesn't?

> Also if you're adding this in, why change aapt?

Because I originally thought that was going to fix the filtering issue but it didn't. I forgot to remove it.
