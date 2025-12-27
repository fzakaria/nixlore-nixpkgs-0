From: "zkourouma" <zkourouma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ivpn-service: Add v2ray support
Date: Sat, 27 Dec 2025 13:05:43 +0000
Message-ID: <474377.c3693965727@nixpkgs.nixlore.dev>
In-Reply-To: <474377@nixpkgs.nixlore.dev>
References: <474377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474377#issuecomment-3693965727
X-GitHub-Login: zkourouma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the PR!
> 
> Have you had success using v2ray on this branch? Having tried it just now, I ran into an error:
> 
> ```
> ❯ nix run github:nixos/nixpkgs/refs/pull/474377/head#ivpn -- connect -v2ray quic -p wireguard -fastest
> [...]
> Error: failed to connect: V2Ray binary: stat /nix/store/dgpk1pn9ykm6y1k1rj1i53ja7y9qiwf9-ivpn-service-3.15.0/v2ray/v2ray: no such file or directory
> ```
> 
> I also couldn't find a `v2ray` build tag anywhere in the codebase, could you point me to where you got that from?
> 
> I believe that in order to build with `v2ray`, we'd need to pull in the nix packaged version of it and make `ivpn` find it like it does `obfs4proxy` and similar, [see here](https://github.com/NixOS/nixpkgs/blob/3e2499d5539c16d0d173ba53552a4ff8547f4539/pkgs/by-name/iv/ivpn-service/package.nix#L51)

ah okay thanks for the tip. i wasn't quite sure how to test it beyond the build, but adding the executable dependency makes a lot more sense. i think i read somewhere that you can use build tags for cases like these but i should have double checked the codebase and dug a little deeper. i'll work on the updated implementation and test it with nix run
