From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 15:44:11 +0000
Message-ID: <571327.rc4208899323@nixpkgs.nixlore.dev>
In-Reply-To: <571327.rc4208611758@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.rc4208611758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4208899323
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -44,14 +44,9 @@
>    # Features available to override, the list of them is in featuresInfo. They
>    # are all turned on by default.
>    features ? { },
> -  # If one wishes to use a different src or name for a very custom build
> -  overrideSrc ? { },

It's actually relatively the same as before, if I did this correctly:

Before:
`gnuradio.override { unwrapped = gnuradio.unwrapped.override { overrideSrc = x; version = x; }; }`

This PR:
` gnuradio.override { unwrapped = gnuradio.unwrapped.overrideAttrs { version = x; src = x; }; }`
