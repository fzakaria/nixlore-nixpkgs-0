From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tailscale-serve: wait for backend readiness
Date: Tue, 01 Dec 2026 18:27:06 +0000
Message-ID: <546003.rc4758926959@nixpkgs.nixlore.dev>
In-Reply-To: <546003.patch.353a10a2d5cf@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev> <546003.patch.353a10a2d5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003#discussion_r4758926959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tailscale-serve.nix b/nixos/tests/tailscale-serve.nix
> @@ -0,0 +1,76 @@
> [...]
> +      rm "$out/bin/tailscale" "$out/${waitUnit}"
> +      ln -s "${lib.getExe tailscaleCli}" "$out/bin/tailscale"
> +      substitute "${pkgs.tailscale}/${waitUnit}" "$out/${waitUnit}" \
> +        --replace-fail "${lib.getExe pkgs.tailscale}" "${lib.getExe tailscaleCli}"
> +    '';
> +    meta.mainProgram = "tailscale";
> +  };
> +in

I don't like this. We test our mock, not the upstream program.
