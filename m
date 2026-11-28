From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Sat, 28 Nov 2026 18:20:13 +0000
Message-ID: <582670.rc4728277452@nixpkgs.nixlore.dev>
In-Reply-To: <582670.patch.dae7f99c2dfd@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.patch.dae7f99c2dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4728277452
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
> @@ -21,6 +23,9 @@ pub fn activate(prefix: &str, toplevel: impl AsRef<Path>, config: &Config) -> Re
>      log::info!("Setting up firmware search paths...");
>      setup_firmware_search_path(&config.firmware)?;
> 
> +    log::info!("Setting up /usr/bin...");
> +    setup_usrbin(prefix)?;

We need to be able to disable this. I want to be able to still build systems without /usr, /usr/bin, /bin, etc. entirely. As is, this will kill verity on /usr.

That's why I'd let the binsh script take care of creating /usr/bin and symlinking it to /bin while letting the usrbin script take care of only /usr/bin/env (and accordingly in nixos-init).
