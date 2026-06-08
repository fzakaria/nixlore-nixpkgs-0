From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Mon, 08 Jun 2026 21:00:18 +0000
Message-ID: <517382.c4653500832@nixpkgs.nixlore.dev>
In-Reply-To: <517382@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#issuecomment-4653500832
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar OK, I think I've got it, and the PR itself is fine. The issue is where the override ended up in your tree.

I reproduced the full flow against the rpi source: a defconfig forced to `CONFIG_LOCALVERSION="-v8"` plus an answer file carrying the sentinel. `make config` does keep `-v8` (an empty interactive answer won't override a non-empty default), but the strip pass then rewrites `.config` and `auto.conf` to `CONFIG_LOCALVERSION=""`. Running that through `make oldconfig` and `make prepare`, `kernel.release` comes out as plain `6.12.75`, no suffix. The Nix side checks out too (`freeform ""` evaluates to `LOCALVERSION __NIXPKGS_EMPTY_STRING__`).

The reason you're still on `-v8`: your build is 6.12.87, but `LOCALVERSION = freeform ""` is in the `common` block of `fixupStructuredConfig`, and that block only gets attached to `linux.v6_12_25`. `v6_12_87` is a bare entry with no fixup, so the override never reaches it and you fall back to the defconfig's `-v8`.

The `sed` you deleted lived in `package.nix`'s `postConfigure` and ran for every kernel. Its replacement needs that same global spot. In `mkConfig`:

```nix
structuredExtraConfig = configFixup // genericConfig // {
  LOCALVERSION = lib.kernel.freeform "";
};
```

That applies it to all versions and the `modDirVersion` check should pass. The `-v7` vs `-v8` detail is a red herring by the way, just a different defconfig with the same mechanism.
