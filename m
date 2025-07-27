From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quasar: init at 0-unstable-2024-12-23
Date: Sun, 27 Jul 2025 08:46:03 +0000
Message-ID: <428784.rc2233868988@nixpkgs.nixlore.dev>
In-Reply-To: <428784.patch.50a6b54f416e@nixpkgs.nixlore.dev>
References: <428784@nixpkgs.nixlore.dev> <428784.patch.50a6b54f416e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428784#discussion_r2233868988
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quasar/package.nix b/pkgs/by-name/qu/quasar/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    mkdir -p $out/lib/{lv2,vst,vst3}
> +
> +    pushd out
> +      cp Quasar $out/bin
> +      cp -r Quasar.lv2 $out/lib/lv2
> +      cp -r Quasar.vst3 $out/lib/vst3
> +      cp Quasar.vst2.so $out/lib/vst/Quasar.so
> +    popd

This doesn't look like a clean one. like `$out/Quasar` still exists? Also please use `install` instead of `mkdir` and `cp`
