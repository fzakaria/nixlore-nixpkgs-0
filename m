From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musializer: init at alpha2
Date: Fri, 16 Oct 2026 04:03:33 +0000
Message-ID: <431986.c6207806827@nixpkgs.nixlore.dev>
In-Reply-To: <431986@nixpkgs.nixlore.dev>
References: <431986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431986#issuecomment-6207806827
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When trying to play a song it seems that there is sound. Not sure what is happening, the logs says "Device initialized successfully"

The missing sound was miniaudio falling back to its null backend: it loads ALSA/PulseAudio at runtime, and those libraries weren't on the library path, while it still logged "Device initialized successfully". `alsa-lib` and `libpulseaudio` are now added to the wrapper, and playback works on both PulseAudio and PipeWire.
