From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Wed, 28 Jan 2026 00:02:10 +0000
Message-ID: <484013.c3808189788@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3808189788
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird I tried building the packages in GHA just by themselves and it succeeded, so my guess now is that it happens when the system is under stress. Will keep trying to reproduce.

You could try running the `stress` CLI tool to simulate max CPU usage for example.

> Regardless, do you know of a way to get the contents of $out right before the build fails due to hash mismatch? I know --keep-failed exists, but that doesn't seem to leave $out anywhere.

Maybe there's a better way for what you're asking specifically, but adding [`breakpointHook`](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/breakpoint.section.md) to `nativeBuildInputs` is nice for debugging. Similarly to how the `owenthereal/action-upterm` action gives you SSH access and a shell into the runner, `breakpointHook` gives you a shell inside the Nix build sandbox. You have access to variables like `$out` for the final result, and you get dropped into IIRC `/build` which is where `$src` is usually unpacked and most commands usually act on the files inside this directory. You can inspect the files, but if you need additional tools you should add them to `nativeBuildInputs` for the derivation. For `fetchPnpmDeps` you probably want to add this here: https://github.com/NixOS/nixpkgs/blob/000f30904f095b5b107f5248102400b8844067d7/pkgs/build-support/node/fetch-pnpm-deps/default.nix#L70-L78.

> runner@runnervmymu0l:~/work/dotfiles/dotfiles$ nix-shell -p nix-info --run "nix-info -m"
> error:

That's a bit more finicky, for that to work I think you need to add a `nixpkgs` channel with `nix-channel`, but I haven't used that in a while. You should get the same result with `nix run nixpkgs#nix-info -- -m`.
