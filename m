From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Sat, 28 Feb 2026 23:21:41 +0000
Message-ID: <492341.rc2868010305@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2856557746@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2856557746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2868010305
X-GitHub-Login: SuperSandro2000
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

I used the last commit in that directory for the current music-assistant release.

> Why not `unstableGitUpdater` and track upstream?

I didn't think about that.

----

Looking at the changes there seem to be some PRs which change a lot in python code and update the binaries. Not sure if they are not doing incompatible changes in there and if updating early would break things.

https://github.com/music-assistant/server/commit/f91e438b46d16d9cc0f9722550c5be636f726765
https://github.com/music-assistant/server/commit/ac0d9c255ef08b4b679e8b3ed5f9fa2a77ad1bfa
