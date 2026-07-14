From: "syntheit" <syntheit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Tue, 14 Jul 2026 23:34:05 +0000
Message-ID: <507477.rc3583336529@nixpkgs.nixlore.dev>
In-Reply-To: <507477.rc3198114884@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.rc3198114884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3583336529
X-GitHub-Login: syntheit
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

They're Windscribe forks (Windscribe/wstunnel, Windscribe/amneziawg-go, Windscribe/ctrld), not the upstream projects in nixpkgs. Building from source is doable but not trivial, I can do it later as a follow-up. Lmk what you think
