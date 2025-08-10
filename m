From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Sun, 10 Aug 2025 14:23:56 +0000
Message-ID: <432051.c3172669807@nixpkgs.nixlore.dev>
In-Reply-To: <432051@nixpkgs.nixlore.dev>
References: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3172669807
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jacobeulogio Great work, feel free to open a PR for the `makeWrapper` fix. However, use `makeBinaryWrapper` instead (see https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper).

> Using the makeBinaryWrapper implementation is usually preferred, as it creates a tiny compiled wrapper executable, that can be used as a shebang interpreter. This is needed mostly on Darwin, where shebangs cannot point to scripts, [due to a limitation with the execve-syscall](https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working).
