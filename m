From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digilent: init waveforms and adept
Date: Sat, 29 Aug 2026 19:04:59 +0000
Message-ID: <557780.rc3887408504@nixpkgs.nixlore.dev>
In-Reply-To: <557780.rc3887397436@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev> <557780.rc3887397436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780#discussion_r3887408504
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digilent-waveforms/package.nix b/pkgs/by-name/di/digilent-waveforms/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  digilent-adept,
> +  pipewire,
> +  qt6,
> +}:
> +let
> +  package = stdenv.mkDerivation rec {
> +    pname = "digilent-waveforms";
> +    version = "3.25.1";

Also, these custom phases are missing the runHook pre / post calls (e.g. preUnpack/postUnpack in unpackPhase, preInstall/postInstall in installPhase). It's convention in nixpkgs to include them so other setup-hooks can hook into these phases.
