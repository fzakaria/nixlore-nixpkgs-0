From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolercontrol: 3.1.1 -> 4.1.0
Date: Mon, 23 Mar 2026 05:25:49 +0000
Message-ID: <500680.c4108097544@nixpkgs.nixlore.dev>
In-Reply-To: <500680@nixpkgs.nixlore.dev>
References: <500680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500680#issuecomment-4108097544
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no Rust magic for `@hwdata@` substitution that I know of either, it's just an in-built placeholder that we've also used. If there's a better way to do this upstream, just let me know.

At least in our case, the `hwdata` package has a pkg-config module that can be queried.

```
↪ pkg-config hwdata --variable pkgdatadir
//nix/store/aawmr0qkl31afm70hgkgcrbm5412i6cn-hwdata-0.401/share/hwdata
```

Not familiar with Rust stuff, but if you could check for the optional presence of pkg-config and a `hwdata` module at build time and add a corresponding path to the start of `DB_PATHS`, that might be better than having an entry at the end of that list that always fails unless someone patched the source code.

> Another point I'm not sure of in Nix: with 4.0.0 we have our own sensors-detect-esk enhanced implementation for super I/O chips, particularly to help with newer motherboard kernel module detection and loading. You'll see it near the top of the startup logs like so:
> 
> ```
> cc_detect] Starting Super-I/O hardware detection
> ```
> 
> It's a soft failure should it fail, but tries to access `/dev/port` to check for known chips and can runs commands. If it doesn't work it's not a big deal right now, and I'm honestly not sure how NixOS handles things like out-of-tree kernel modules for newer boards, if at all.

https://wiki.nixos.org/wiki/Linux_kernel#Out-of-tree_kernel_modules

```
↪ ll /dev/port 
crw-r----- 1 root kmem 1, 4 23. Mär 00:40 /dev/port
```

```
[2026-03-22T23:41:01Z INFO  cc_detect] Starting Super-I/O hardware detection
[2026-03-22T23:41:01Z INFO  cc_detect::superio] Detected Nuvoton NCT5532D/NCT6779D Super IO Sensors at 0x2E id:0xC562 (driver: nct6775) (Fallback path)
[2026-03-22T23:41:01Z INFO  coolercontrold] Nuvoton NCT5532D/NCT6779D Super IO Sensors (driver: nct6775, status: skipped_no_modprobe)
```
