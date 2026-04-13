From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spoutwire: init at 0.4.5, pipedflow: init at 0.3.2
Date: Mon, 13 Apr 2026 19:48:46 +0000
Message-ID: <509289.c4239187496@nixpkgs.nixlore.dev>
In-Reply-To: <509289@nixpkgs.nixlore.dev>
References: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289#issuecomment-4239187496
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased on master and made the following changes:
- The `build.sh` script is no longer run, instead `mesonFlags` are set and hooks are defined
- The dependency `pipewire` is now added as a dynamic library and no longer as a static library
- The usage will print `spout2pw` instead of `$0` or `$(realpath 0)`, because using the `realpath` will show the nix store path and if that is added to the Steam launch options it will stop working after an update and garbage collection of the store
