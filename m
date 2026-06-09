From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlyre: init at 0.9.0
Date: Tue, 09 Jun 2026 07:52:12 +0000
Message-ID: <527886.rc3378809676@nixpkgs.nixlore.dev>
In-Reply-To: <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
References: <527886@nixpkgs.nixlore.dev> <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527886#discussion_r3378809676
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/texlyre/package.nix b/pkgs/by-name/te/texlyre/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    hash = "sha256-mj+i+6n14Koo9TYaygrCgFg0OLfBZnnL6rE3PkJGa9w=";
> +  };
> +  busytexAssets = fetchzip {
> +    url = "https://github.com/TeXlyre/texlyre-busytex/releases/download/assets-v1.1.1/busytex-assets.tar.gz";
> +    hash = "sha256-CLhLYLNXsJflX6o642EEJu+hxwoy3zkzfAOShiZGVPg=";
> +    stripRoot = false;
> +  };
> +in

Why not define these directly in passthru? we're already accessing them from there and I don't see any immediate advantage with also using a `let in` block.
