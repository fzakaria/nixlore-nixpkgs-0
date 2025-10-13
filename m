From: "harryaskham" <harryaskham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.hipblaslt
Date: Mon, 13 Oct 2025 08:30:24 +0000
Message-ID: <449880.c3396407874@nixpkgs.nixlore.dev>
In-Reply-To: <449880@nixpkgs.nixlore.dev>
References: <449880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449880#issuecomment-3396407874
X-GitHub-Login: harryaskham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since Google gets people here when looking for the hipblaslt build failure: it is being fixed right now, see [#451188](https://github.com/NixOS/nixpkgs/pull/451188) If you don't know where this package comes from - it means it's most likely from ollama.

> If you're having this problem, and it is not because of Ollama, it's probably Steam. It's also currently broken because of this. Steam builds an FHS with rocBLAS, which uses hipBLASlt to build, as far as I understand.

Thanks - in my case disabling hardware.graphics.* reference to hipblastlt and ollama weren't enough, and disabling Steam is difficult b/c I run gamescope-session. Tried to pin against `nixpkgs.url = "github:nixos/nixpkgs/d33e926c80e6521a55da380a4c4c44a7462af405";` as it looked like the last successful Hydra build of `hipblaslt` (https://hydra.nixos.org/job/nixpkgs/trunk/rocmPackages.hipblaslt.x86_64-linux - 6.3.3 ~1 month ago) but got a slew of other failures and going back much further in time isn't useful.

Ultimately I've just had to set `rocmSupport = false` for now, as well as overlaying the whole of rocmPackages with the version from 25.05.
