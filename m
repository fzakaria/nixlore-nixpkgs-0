From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Mon, 11 Aug 2025 09:30:11 +0000
Message-ID: <432051.c3173938830@nixpkgs.nixlore.dev>
In-Reply-To: <432051@nixpkgs.nixlore.dev>
References: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3173938830
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blurgyy I know. Your mentioned comment was the answer to https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3172643036

> > [@jacobeulogio](https://github.com/jacobeulogio) could you also try, if using `stdenv.mkDerivation` + `autoPatchelfHook` also fixes the issue. I think this would be the more elegant solution.
> 
> @delafthi using `stdenv.mkDerivation` + `autoPatchelfHook` doesn't seem to work. Same issue happens
> 
> Then again I am a nix noob and might be doing something wrong. 

In the next comment I agree that we go with the `makeWrapper` implementation. See https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3172669807.

> [@jacobeulogio](https://github.com/jacobeulogio) Great work, feel free to open a PR for the `makeWrapper` fix. However, use `makeBinaryWrapper` instead (see https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper).
> 
> > Using the makeBinaryWrapper implementation is usually preferred, as it creates a tiny compiled wrapper executable, that can be used as a shebang interpreter. This is needed mostly on Darwin, where shebangs cannot point to scripts, [due to a limitation with the execve-syscall](https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working).
