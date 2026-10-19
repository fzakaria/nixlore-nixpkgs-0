From: "luccahuguet" <luccahuguet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: voice mode fails on non-NixOS PipeWire hosts (ALSA plugin not found)
Date: Mon, 19 Oct 2026 19:32:46 +0000
Message-ID: <575600.c6275570844@nixpkgs.nixlore.dev>
In-Reply-To: <575600@nixpkgs.nixlore.dev>
References: <575600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575600#issuecomment-6275570844
X-GitHub-Login: luccahuguet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that shape works for me: `withAlsaPlugins ? false`, a `symlinkJoin` of `pipewire` and `alsa-plugins`, and `--set-default ALSA_PLUGIN_DIR`. Your measurements make a good case for opt-in.

I'll open the PR against master so it doesn't wait on #569098. Whichever lands second can rebase; it's one wrapper line. One note: like the old `LD_LIBRARY_PATH` prefix, `ALSA_PLUGIN_DIR` is inherited by commands `claude` runs. Being opt-in and `--set-default` limits that to users who enable it, and I'll say so in the flag's comment.

Drafted with Claude Code (Claude Opus 5.5); reviewed by me.
