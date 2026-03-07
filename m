From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] librechat: 0.8.0 -> 0.8.4
Date: Sat, 07 Mar 2026 20:42:10 +0000
Message-ID: <497688.rc2900487008@nixpkgs.nixlore.dev>
In-Reply-To: <497688.patch.58002df66d70@nixpkgs.nixlore.dev>
References: <497688@nixpkgs.nixlore.dev> <497688.patch.58002df66d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497688#discussion_r2900487008
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
> @@ -30,28 +29,13 @@ buildNpmPackage rec {
>      # Also, we set the `bin` property to the server script to benefit from the
>      # auto-generated wrapper.
>      ./0001-npm-pack.patch
> -    # LibreChat tries writing logs to the package directory, which is immutable
> -    # in our case. We patch the log directory to target the current working directory
> -    # instead, which in case of NixOS will be the service's data directory.
> -    ./0002-logs.patch

Note: by removing this patch and setting the `LIBRECHAT_LOGS_DIR` in the NixOS module, running the binary without the module now has a breaking change that it requires setting the variable. If preferred I'm happy to wrap the binary with this variable.
