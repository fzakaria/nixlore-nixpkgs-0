From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: voice mode fails on non-NixOS PipeWire hosts (ALSA plugin not found)
Date: Mon, 19 Oct 2026 06:10:42 +0000
Message-ID: <575600.c6260881753@nixpkgs.nixlore.dev>
In-Reply-To: <575600@nixpkgs.nixlore.dev>
References: <575600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575600#issuecomment-6260881753
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @luccahuguet 

I can't reproduce it on NixOS: the PipeWire module writes the plugin's absolute path and the alsa-lib patch falls back to `ALSA_PLUGIN_DIR`. That's why this only hits non-NixOS hosts.

I have a related PR in #569098 that drops the `LD_LIBRARY_PATH` prefix from the wrapper and puts alsa-lib into `DT_RPATH` instead, because the variable leaked into every command claude runs and broke host binaries on version mismatch.

It does not fix this issue, since it's the same alsa-lib looking in the same plugin dir, but it removes the line you'd add next to, if that gets merged eventually.

My take on this change:

- **Off by default**, via a `withAlsaPlugins ? false` (or similar). Measured on x86_64-linux against claude-code 2.1.303 (357.9 MiB closure): `pipewire` adds 560.5 MiB, `alsa-plugins` on top of that another 35.6 MiB. NixOS users don't need it at all, so the default shouldn't make everyone pay ~600 MiB.
- **`pipewire` + `alsa-plugins`** in one `symlinkJoin`, like `alsa-utils` and `handy` do. The extra 35.6 MiB also covers hosts routing ALSA to PulseAudio or JACK.
- **`--set-default ALSA_PLUGIN_DIR`**, so a value set by the user or the system wins.
