From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: use finalAttrs instead of rec, part 1
Date: Tue, 10 Feb 2026 16:13:04 +0000
Message-ID: <489110.rc2788909050@nixpkgs.nixlore.dev>
In-Reply-To: <489110.rc2788499465@nixpkgs.nixlore.dev>
References: <489110@nixpkgs.nixlore.dev> <489110.rc2788499465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489110#discussion_r2788909050
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix b/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
> @@ -8,23 +8,23 @@
> [...]
>    jack-example-tools,
>  }:
> -stdenv.mkDerivation rec {
> +let
> +  plugins = [
> +    helmholtz
> +  ];
> +  pitchTracker = puredata-with-plugins plugins;

Oh right, somehow missed that it wouldn't reflect in diff. Consider this resolved (I don't have the button)
