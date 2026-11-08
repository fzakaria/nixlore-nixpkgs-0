From: "AidanGauthier" <AidanGauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: codex 0.167.0 (aws-lc-sys cannot find system AWS-LC)
Date: Sun, 08 Nov 2026 22:02:26 +0000
Message-ID: <585124.c6727732154@nixpkgs.nixlore.dev>
In-Reply-To: <585124@nixpkgs.nixlore.dev>
References: <585124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585124#issuecomment-6727732154
X-GitHub-Login: AidanGauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra build [352375137](https://hydra.nixos.org/build/352575137) fails with this error. The cause seems to be the changes to `rustPlatform.cargoSetupHook` in [commit `44cddf9`](https://github.com/NixOS/nixpkgs/commit/44cddf92c432c6abfe193c88e705c5b3e9498a14), which forces the use of system libraries for `aws-lc`, among others, including `oniguruma`, `sqlite`, and `zstd` (each of which cause similar missing library errors in the `codex-0.167.0` build on my machine). I was able to build successfully on `x86_64-linux` at `nixos-unstable` revision [`f4a03c0`](https://github.com/NixOS/nixpkgs/commit/f4a03c008967841f2a0b3cb7c436fc6fc31671f6) by replacing `pkgs.codex` with

```
(pkgs.codex.overrideAttrs (old: {
    buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.aws-lc pkgs.oniguruma pkgs.sqlite pkgs.zstd ];
}))
```
