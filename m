From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/reaction: init
Date: Sat, 13 Dec 2025 14:21:03 +0000
Message-ID: <468019.rc2616334165@nixpkgs.nixlore.dev>
In-Reply-To: <468019.rc2615074231@nixpkgs.nixlore.dev>
References: <468019@nixpkgs.nixlore.dev> <468019.rc2615074231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468019#discussion_r2616334165
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -0,0 +1,194 @@
> [...]
> +              ${lib.getExe cfg.package} test-config -c ${settingsDir}
> +              touch $out
> +            ''
> +          );
> +
> +      # Easier to debug conf when we have direct access to it,
> +      # rather than having to look for it in the systemd service file.
> +      environment.etc."reaction".source = settingsDir;

I added this because I found it useful to have more direct access to the conf, when debugging conf.
But this is not the common way to go. Personally I like to skip having to look for the conf path in the systemd service file.

But I have no other argument for it, if you want to remove that that's ok.
