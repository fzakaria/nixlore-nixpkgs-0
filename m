From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sun, 26 Oct 2025 14:07:35 +0000
Message-ID: <448456.c3448574942@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3448574942
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`"$HOME"/.local/share/DaVinciResolve/logs/ResolveDebug.txt` can sometimes contain useful information.

You could try something like `tmphome=mktemp -d; env -i HOME="$tmphome" PATH="$PATH" XDG_RUNTIME_DIR="$XDG_RUNTIME_DIR" DISPLAY="$DISPLAY" ./result/bin/davinci-resolve` to help isolate away some confounding things.

However: I’ll note that I have a dual AMD and Nvidia setup. So I’ve now discovered that:

- When both AMD and Nvidia drivers are loaded: I can repro both the hang and success as above deterministically.
- When AMD is loaded but Nvidia is not and the Nvidia GPU is bound to vfio-pci: Resolve hangs when loading a project even with the otherwise-same system state as the previous bullet (this happens even if I remove Nvidia config so it is not in `/run/opengl-drivers`). So there seems to be a bigger problem with AMD, but the bisecting commit makes it worse 🤔.
