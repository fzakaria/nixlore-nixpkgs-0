From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Tue, 17 Sep 2024 21:44:03 +0000
Message-ID: <341215.rc1764054874@nixpkgs.nixlore.dev>
In-Reply-To: <341215.patch.a3b6bbfec12d@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.patch.a3b6bbfec12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1764054874
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qubes-dom0.nix b/nixos/modules/virtualisation/qubes-dom0.nix
> @@ -0,0 +1,272 @@
> [...]
> +      value = {
> +        source = "${pkg}/etc/${path}/*";
> +        target = path;
> +      };
> +    }) list
> +  );
> +  # mkMergedEtc can only perform shallow copy, but deep is needed here.
> +  mkMergedEtcByCopy = path: list: {

I think symlinkJoin will do just fine here.
