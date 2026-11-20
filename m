From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorscan: execute popcnt instruction on machine not supporting it.
Date: Fri, 20 Nov 2026 19:50:02 +0000
Message-ID: <590951.c7049113821@nixpkgs.nixlore.dev>
In-Reply-To: <590951@nixpkgs.nixlore.dev>
References: <590951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590951#issuecomment-7049113821
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try it with [#589746](https://github.com/NixOS/nixpkgs/pull/589746)

I tried it (thought did not pushed it on the server). I still show that popcnt is present in the generic path.

What did work is:

```nix
nixpkgs.overlays = [
  (final: prev: {
    vectorscan = prev.vectorscan.overrideAttrs (old: {
      postPatch = old.postPatch + ''
        substituteInPlace cmake/cflags-x86.cmake \
          --replace-fail 'set(ARCH_C_FLAGS "-msse4.2")' 'set(ARCH_C_FLAGS "-msse4.2 -mno-popcnt")' \
          --replace-fail 'set(ARCH_CXX_FLAGS "-msse4.2")' 'set(ARCH_CXX_FLAGS "-msse4.2 -mno-popcnt")' \
      '';
    });
  })
];```

(a bit weird, as the line just below also seems to require ``x86-64-v2``, but the gcc flag logged with ``VERBOSE=1`` explicitly show it uses ``x86_64`` as arch, with no ``x86-64-v2`` in sight. My guess is that it is overwritten later. I do not complain.)

I’ll go open an issue upstream for guidance, on whether I should enable those flags by default (which I suspect may disabled popcnt even on specialised library) or not.
