From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: using withPlugins fails update on new caddy version
Date: Sun, 14 Jun 2026 19:03:00 +0000
Message-ID: <450289.c4702740282@nixpkgs.nixlore.dev>
In-Reply-To: <450289@nixpkgs.nixlore.dev>
References: <450289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450289#issuecomment-4702740282
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone interested, I've just published [`nix-caddy-withplugins`](<https://github.com/MichailiK/nix-caddy-withplugins>), a Caddy package that:

1. effectively re-implements xcaddy in Nix
2. separates fetching of Caddy & fetching of plugins into two FODs.

So the hash you provide to `nix-caddy-withplugins` should ([almost](<https://github.com/MichailiK/nix-caddy-withplugins#caveat>)) never change.

It works by:
1. Using a FOD to download Caddy (& its modules/dependencies) and outputting the modules as a [`GOPROXY`](<https://go.dev/ref/mod#goproxy-protocol>).
2. Using another FOD to fetch Caddy (using the previous `GOPROXY`) as well as your plugins. This new `GOPROXY` is compared to the previous Caddy `GOPROXY` and any duplicate modules get removed. The resulting `GOPROXY` gets output.
   - Effectively, this means that the second FOD only contains the Go modules of your plugins (& their dependencies,) meaning the hash of this FOD should (almost) never change.
3. Both `GOPROXY`s are used to build Caddy.

Unfortunately, this is very likely not upstreamable to nixpkgs as-is, due to the fairly hacky nature of diffing/subtracting two `GOPROXY`s like that, but hopefully this still comes across as a useful resource.
