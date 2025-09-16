From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Tue, 16 Sep 2025 18:37:19 +0000
Message-ID: <443520.rc2353338561@nixpkgs.nixlore.dev>
In-Reply-To: <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2353338561
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aic8800-firmware/package.nix b/pkgs/by-name/ai/aic8800-firmware/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cp -rv src/USB/driver_fw/fw/* $out/lib/firmware/aic8800_fw/USB/
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.source = {
> +    inherit (finalAttrs) version src;
> +  };

You can just do `aic8800-firmware.version` etc. No need to copy them into passthru.
