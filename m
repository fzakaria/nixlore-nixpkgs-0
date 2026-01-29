From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonfly-reverb: cleanup; add build options; disable vst2; add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 05:26:26 +0000
Message-ID: <471715.rc2740015820@nixpkgs.nixlore.dev>
In-Reply-To: <471715.rc2739961074@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev> <471715.rc2739961074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715#discussion_r2740015820
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonfly-reverb/package.nix b/pkgs/by-name/dr/dragonfly-reverb/package.nix
> @@ -6,23 +6,42 @@
>    libGL,
>    pkg-config,
>    libx11,
> +
> +  buildStandalone ? true,
> +  buildVST3 ? true,
> +  buildLV2 ? true,
> +  buildCLAP ? true,

I believe that size is not the main concern here. Build options are great for minimizing clutter in DAWs, many of which display all formats of a plugin. Speaking about REAPER, it's hard to make a configuration that's controlled by NixOS immutably, because it stores many options in one file: some of them can be considered settings and some "state" (such as a list of last opened projects or window positions). It's inconvenient to override the `installPhase` of audio plugins. Also, there is a PR for `projucer` hook that simplifies the process of packaging JUCE plugins. If there would be a hook for JUCE plugins that use CMake build system *(`makeJUCEPlugin`?)*, it would help avoiding this many conditional checks in each package. I believe that all non-standalone formats of this plugin have identical functionality.
