From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou-plugins-juce: init at 0.1.0
Date: Tue, 28 Oct 2025 12:21:40 +0000
Message-ID: <456010.rc2469381424@nixpkgs.nixlore.dev>
In-Reply-To: <456010.patch.f6e5f353191a@nixpkgs.nixlore.dev>
References: <456010@nixpkgs.nixlore.dev> <456010.patch.f6e5f353191a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456010#discussion_r2469381424
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/vst3
> +
> +    for plugin in TwoBandStereo SlopeFilter EasyOverdrive AmplitudeModulator; do

I have a suggestion that would make this part much nicer to maintain:

Write a list of strings in `passthru.plugins`, and here create a string using Nix functions, that will copy these plugins one by one. When generating this list of commands, use `finalAttrs.finalPackage.passthru.plugins`, and this way users will be able to write a different list of plugins in case the package will be unmaintained or in case they will use a fork with more plugins or whatever.
