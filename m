From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Thu, 05 Nov 2026 14:57:53 +0000
Message-ID: <481455.rc4482030004@nixpkgs.nixlore.dev>
In-Reply-To: <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4482030004
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    "gui"
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $gui/bin
> +    mv $out/bin/cfait-gui $gui/bin/cfait-gui
> +    wrapProgram $gui/bin/cfait-gui \
> +      --prefix LD_LIBRARY_PATH : "${

We should not set LD_LIBRARY_PATH in a wrapper, if there are library loading issues we can patch the binary itself instead of modifying the environment.

I think that these should be put into buildInputs; is there a reason that they are not?
