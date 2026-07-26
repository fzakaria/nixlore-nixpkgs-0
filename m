From: "naif-alsaleh" <naif-alsaleh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11 595.71.05 on release-26.05 ships an empty nvidia-dbus.conf, breaking dbus-broker (unbootable)
Date: Sun, 26 Jul 2026 16:09:43 +0000
Message-ID: <545966.c5084287637@nixpkgs.nixlore.dev>
In-Reply-To: <545966@nixpkgs.nixlore.dev>
References: <545966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545966#issuecomment-5084287637
X-GitHub-Login: naif-alsaleh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed — same derivation (`k9bcmgjw…`). After isolating it, the picture is certain:

On my host that exact derivation **reproducibly builds an empty `nvidia-dbus.conf`**. I checked `--rebuild` is trustworthy with a control: `--rebuild` on a perturbed variant (same package + a no-op `postPatch`) matches its valid 216-byte output, while `--rebuild` on `k9bcmgjw…` matches the empty output — so it's a genuine fresh build, not a substituted path.

It's **non-deterministic / host-sensitive**: any perturbation of the derivation builds a valid 216-byte conf here (a no-op `postPatch`, or debug hooks — I instrumented one: 216 bytes at both unpack and pre-install). You build it valid on 20 cores; I build it empty on a 32-core 7950X. Not parallelism (empty persists at `--cores 1 --max-jobs 1`), the build FS is ext4, and the `.run` payload is fine (makeself extracts 216 bytes).

The empty copy that bricked my boot was substituted from `cache.nixos-cuda.org` (signed by it, `ultimate:false`) — that cache built on the empty side too, so it reaches its users.

Net: `builder.sh` installing on `[ -e ]` rather than `[ -s ]` turns a non-deterministic empty extract into a silently unbootable system. I'd like to send the `[ -s ]` guard (error on an empty extract) as a robustness fix independent of the underlying race — OK to open that PR?
