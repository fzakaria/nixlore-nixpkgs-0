From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Wed, 11 Sep 2024 17:04:27 +0000
Message-ID: <341215.rc1755181774@nixpkgs.nixlore.dev>
In-Reply-To: <341215.patch.e77552104d57@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.patch.e77552104d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1755181774
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qubes-core-qrexec/default.nix b/pkgs/development/python-modules/qubes-core-qrexec/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +    gtk3
> +  ];
> +
> +  # Should also be packaged as vm-only?
> +  installTargets = [ "install-base" "install-dom0" "install-vm" ];
> +
> +  postFixup = ''
> +    mv $out/${python.sitePackages}/usr/bin $out/bin

This should be before `fixupPhase`.
