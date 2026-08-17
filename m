From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Mon, 17 Aug 2026 11:17:57 +0000
Message-ID: <538226.rc3795874344@nixpkgs.nixlore.dev>
In-Reply-To: <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev> <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#discussion_r3795874344
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +    cmakeFlags = finalAttrs.cmakeFlags ++ [
> +      (lib.cmakeBool "MILLENNIUM_NIX_64BIT" true)
> +    ];
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/lib/
> +      install -Dm755 libmillennium_hhx64.so           $out/lib/libmillennium_hhx64.so

Giga nit: 555, not 755, Nix will normalize the write bit away anyway.
