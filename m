From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Thu, 26 Feb 2026 02:27:46 +0000
Message-ID: <492341.rc2856557746@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.c6be07d7b5a8@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.c6be07d7b5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2856557746
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliairplay/package.nix b/pkgs/by-name/cl/cliairplay/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  version = "0.0.0-unstable-2025-12-30";
> +
> +  src = fetchFromGitHub {
> +    owner = "music-assistant";
> +    repo = "cliairplay";
> +    # we try to closely match the commit used in the last music-assistant release from
> +    # https://github.com/music-assistant/server/tree/dev/music_assistant/providers/airplay/bin
> +    rev = "4660d886585d6bf8f32e889feec2a0e8975c51dc";

Where does the commit id come from? The link goes to a directory with binaries.

Why not `unstableGitUpdater` and track upstream? Tracking this manually is work and since Airplay is not a moving target it should keep working, no?
