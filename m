From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lima: fails to find virtiofsd on NixOS
Date: Sat, 22 Aug 2026 04:15:35 +0000
Message-ID: <555161.c5377818643@nixpkgs.nixlore.dev>
In-Reply-To: <555161@nixpkgs.nixlore.dev>
References: <555161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555161#issuecomment-5377818643
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can take this one.

Reproduced on NixOS 26.11 (nixpkgs lima 2.2.0, qemu 11.0.3), same failure as yours:
```
{"level":"debug","msg":"Checking vhost directory /nix/store/...-qemu-11.0.3/share/qemu/vhost-user"}
{"level":"debug","msg":"Checking vhost vhostCfg 50-qemu-gpu.json"}
{"level":"debug","msg":"Checking vhost directory /usr/share/qemu/vhost-user"}
{"level":"fatal","msg":"failed to locate virtiofsd"}
```
One correction to the diagnosis, because it changes the fix: `FindVirtiofsd` does not hardcode a
virtiofsd path. It resolves `qemu-system-*` through `$PATH`, walks up to that prefix, and scans
`<prefix>/share/qemu/vhost-user/*.json` for a descriptor with `"type": "fs"` (plus `$HOME/.local`
and `/usr`). Our `virtiofsd` package does install exactly that descriptor, pointed at its own
`$out/bin/virtiofsd`: it lands under the `virtiofsd` prefix, while `limactl`'s wrapper only
puts `qemu` on `PATH`, so the two prefixes never meet. Having `virtiofsd` in
`environment.systemPackages` cannot help, since `PATH` is not what is searched.

So no source patching is needed: giving the wrapper a `symlinkJoin` of `qemu` and `virtiofsd`
instead of `qemu` alone puts the descriptor under the prefix lima already scans, and the binary it
names is still virtiofsd's real store path.

Testing that now on the instance above; PR shortly.
