From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Tue, 16 Sep 2025 18:59:51 +0000
Message-ID: <440684.rc2353386115@nixpkgs.nixlore.dev>
In-Reply-To: <440684.rc2347176539@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev> <440684.rc2347176539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#discussion_r2353386115
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostui/package.nix b/pkgs/by-name/os/ostui/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.Version=${finalAttrs.version}"
> +  ];
> +
> +  env = {
> +    CGO_ENABLED = "1";
> +  };

I've looked upstream, and indeed the checks are not that significant, and I think we can skip the check on Darwin. Perhaps in the future, it might somehow start working properly, but as of now, I think your approach is the most appropriated.
