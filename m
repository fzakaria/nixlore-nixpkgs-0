From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 12:36:40 +0000
Message-ID: <591713.rc4799874835@nixpkgs.nixlore.dev>
In-Reply-To: <591713.rc4798901824@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev> <591713.rc4798901824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#discussion_r4799874835
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -187,16 +258,175 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # The virtual camera is a system extension, which needs signing by a team.
> +    (lib.cmakeBool "ENABLE_VIRTUALCAM" false)
> +    # Syphon's framework and VLC are not packaged for macOS.
> +    (lib.cmakeBool "ENABLE_SYPHON" false)
> +    (lib.cmakeBool "ENABLE_VLC" false)
> +    # On macOS, OBS loads Python 3.8 to 3.11 from where the user points it.
> +    (lib.cmakeBool "ENABLE_SCRIPTING_PYTHON" false)
> +  ]

Applied. Thanks for your review
