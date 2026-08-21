From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Fri, 21 Aug 2026 11:35:48 +0000
Message-ID: <507477.rc3829855816@nixpkgs.nixlore.dev>
In-Reply-To: <507477.rc3198114884@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.rc3198114884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3829855816
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/windscribe.nix b/nixos/modules/services/networking/windscribe.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    # The bundled Go binaries (wstunnel, amneziawg, ctrld) cannot be patched
> +    # by autoPatchelf without crashing, so they retain their original
> +    # /lib64/ld-linux-x86-64.so.2 interpreter. nix-ld provides this path.
> +    programs.nix-ld.enable = true;

As i understand, windscribeopenvpn should remain from the .deb, but the 3 golang deps (windscribewstunnel, windscribeamneziawg, windscribectrld) can be trivially built from source
