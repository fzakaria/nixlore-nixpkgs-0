From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cef-binary: 147.0.10 -> 149.0.5
Date: Sun, 21 Jun 2026 14:38:09 +0000
Message-ID: <522930.c4762306120@nixpkgs.nixlore.dev>
In-Reply-To: <522930@nixpkgs.nixlore.dev>
References: <522930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522930#issuecomment-4762306120
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it ? There seems to be a lot of the same kind of issues in the CEF forum regarding the path of `icudtl.dat`.

At least looking through other packages in nixpkgs that consume cef-binary, FWICT only those that depend on cef-rs do similar path wrangling.

> And by the way, I tried with `symlinkJoin` which was a failure, CEF traverses symlinks and wants the original file in the same folder as `libcef.so`. My final fix was to keep the package as is, and copy what I want to `$out` in the `installPhase`, cf https://github.com/xaltsc/jellyfin-desktop/blob/efe327683a34349ece54a9eb4be3d276b1fde95b/dev/nix/package/_package.nix#L61

Good to know, that might be a recent cef-rs change. https://github.com/tauri-apps/cef-rs/pull/408 maybe?

> Also, unrelated, and I don't know if it's Rust issue rather than a Nix one, but `libcef.so.1` can't find the `libGL.so.1` it depends on in this package. You seem to have a fix in Streamio for that (`wrapGappsSomething (--prefix LD_LIBRARY_PATH {libGL}`), which I copied.

Yes, I guess that's because we don't actually build CEF ourselves but download pre-built binaries. Looks like the patchelf stuff in the cef-binary derivation doesn't catch all dependencies on libGL.
