From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/account-utils: Error message displayed on login
Date: Tue, 08 Sep 2026 19:05:11 +0000
Message-ID: <554085.c5590362709@nixpkgs.nixlore.dev>
In-Reply-To: <554085@nixpkgs.nixlore.dev>
References: <554085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554085#issuecomment-5590362709
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Do you mean `libnss_systemd.so`? I can't seem to find `systemd_nss.so`. That said, i see two potential fixes for this. Either add `systemd` to rpath (`patchelf --set-rpath ${lib.makeLibraryPath [ systemd ]}`) within the `account-utils` package, or add `config.systemd.package` to `LD_LIBRARY_PATH` for the service. I'd be happy with both, slightly preferring the former to keep `account-utils` working on non-nixos systems (which benefit a lot from not needing nixos-style suid binaries in `/run/wrappers`). Adding systemd to rpath may even be an upstreamable change.
