From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virter: add dnsmasq to PATH & install shell completions
Date: Sat, 04 Oct 2025 19:53:33 +0000
Message-ID: <448588.rc2404148922@nixpkgs.nixlore.dev>
In-Reply-To: <448588.patch.5300ad5cb464@nixpkgs.nixlore.dev>
References: <448588@nixpkgs.nixlore.dev> <448588.patch.5300ad5cb464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448588#discussion_r2404148922
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virter/package.nix b/pkgs/by-name/vi/virter/package.nix
> @@ -25,6 +30,30 @@ buildGoModule rec {
> [...]
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/virter \
> +      --prefix PATH ":" ${lib.makeBinPath [ dnsmasq ]}
> +  ''
> +  + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (

Use of an emulator for this is (possibly) discouraged, see https://github.com/NixOS/nixpkgs/pull/422712 ; consider just guarding the execution instead https://nixos.org/manual/nixpkgs/stable/#installshellfiles-installshellcompletion-exampleusage-guarded . Also see https://github.com/NixOS/nixpkgs/pull/442353 .
