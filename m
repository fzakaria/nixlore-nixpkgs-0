From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: fix build when built with GUI support
Date: Tue, 22 Jul 2025 06:15:43 +0000
Message-ID: <427338.rc2221339738@nixpkgs.nixlore.dev>
In-Reply-To: <427338.patch.0d1c07f6bf44@nixpkgs.nixlore.dev>
References: <427338@nixpkgs.nixlore.dev> <427338.patch.0d1c07f6bf44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427338#discussion_r2221339738
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
> @@ -192,7 +193,8 @@ stdenv.mkDerivation {
>      ++ lib.optional pythonSupport python3
>      ++ lib.optional tclSupport tcl
>      ++ lib.optional rubySupport ruby
> -    ++ lib.optional sodiumSupport libsodium;
> +    ++ lib.optional sodiumSupport libsodium
> +    ++ lib.optional ((guiSupport == "gtk2" || guiSupport == "gtk3") && !stdenv.hostPlatform.isDarwin) wayland-scanner;

Is this line too long for the formatter to accept?

```
$ echo -n '    ++ lib.optional ((guiSupport == "gtk2" || guiSupport == "gtk3") && !stdenv.hostPlatform.isDarwin) wayland-scanner;' | wc -c
118
```
