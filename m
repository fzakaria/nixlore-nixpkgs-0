From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Fri, 11 Dec 2026 08:18:08 +0000
Message-ID: <600240.rc4885028296@nixpkgs.nixlore.dev>
In-Reply-To: <600240.rc4878121126@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev> <600240.rc4878121126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#discussion_r4885028296
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sis/package.nix b/pkgs/by-name/si/sis/package.nix
> @@ -0,0 +1,36 @@
> +{

the upstream nixos module of this package has a makewrapper call to systemd, but i did not find that useful for nixpkgs. i see two cases:

- you use a systemd based distro, then you already have all the tools.
- you have a non-systemd distro and even with systemd in the runtime deps it will be broken, right?

the only thing that might happen on systemd based distros on top would be that `sis` expects certain command lines and parameters to work but they don't yet or not any longer - not sure how much prepackaged systemd deps would work better on your system with a too old/too new systemd backend on the system.
