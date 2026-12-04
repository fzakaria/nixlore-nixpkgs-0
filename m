From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 11:00:17 +0000
Message-ID: <591713.rc4798901824@nixpkgs.nixlore.dev>
In-Reply-To: <591713.patch.ff393d727d36@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev> <591713.patch.ff393d727d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#discussion_r4798901824
X-GitHub-Login: Mistyttm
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

This might just be personal pref but I don't think we need to comment every single option. The option names are self explanatory enough.
