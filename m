From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: find virtiofsd for `mountType: virtiofs` on Linux
Date: Tue, 25 Aug 2026 14:26:48 +0000
Message-ID: <555286.c5411890409@nixpkgs.nixlore.dev>
In-Reply-To: <555286@nixpkgs.nixlore.dev>
References: <555286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555286#issuecomment-5411890409
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can, and I will switch if you prefer it. Here is what each form actually does, since the
difference is smaller than it looks and the tradeoff is mostly about who owns the breakage on the
next bump.

### What the join does and does not do

`FindVirtiofsd` never derives the binary path from the prefix. It scans
`<prefix>/share/qemu/vhost-user/*.json`, takes the first descriptor with `"type": "fs"`, runs
`<binary> --version` to reject QEMU's C virtiofsd, and returns `vhostCfg.Binary` verbatim
([qemu.go#L1039-L1108](https://github.com/lima-vm/lima/blob/v2.2.0/pkg/driver/qemu/qemu.go#L1039)).
Our `virtiofsd` already rewrites that descriptor to its own `$out/bin/virtiofsd`
(`pkgs/by-name/vi/virtiofsd/package.nix`, the `sed -i "s|/usr/libexec|$out/bin|g"` before
`postInstall`), so the path lima ends up executing is virtiofsd's own store path either way. The
join only changes which directory the scan reaches.

One thing I should have said plainly in the PR body rather than leaving it in a log excerpt: the
same `filepath.Dir(filepath.Dir(qemuExe))` walk backs the firmware lookup at
[qemu.go#L1275](https://github.com/lima-vm/lima/blob/v2.2.0/pkg/driver/qemu/qemu.go#L1275), so with
the join, `edk2-x86_64-code.fd` also resolves through `qemu-with-virtiofsd/share/qemu/` instead of
through `qemu/share/qemu/`. It is a symlink to the identical file, and the "After" run boots, but
"discovery only" in my commit message overstates it: the join becomes the prefix for everything lima
derives from the qemu binary, not just for the vhost-user scan.

### The source patch, if you want that instead

The minimal honest form is one more candidate directory, not a replacement function:
```diff
     candidates := []string{
        filepath.Join(userLocalDir, relativePath),
        filepath.Join(usrDir, relativePath),
+       "@virtiofsd@/share/qemu/vhost-user",
     }
```
as a `.patch` with `substituteInPlace ... --subst-var-by virtiofsd ${virtiofsd}` in `postPatch`.
That keeps both guards lima put there on purpose: the `"type": "fs"` filter and the `--version`
probe that distinguishes rust virtiofsd from QEMU's, and it keeps `$HOME/.local` and `/usr` ahead of
us, so a user who drops their own descriptor still wins. It leaves the firmware path alone, which is
the one real advantage over the join.

It is worth separating this from the overlay in #555161, which does
`sed -e 's/FindVirtiofsd/FindVirtiofsd_bak/'` and appends a function returning the path
unconditionally. That form skips the `--version` probe and ignores any user-installed backend, and
it leaves a dead `FindVirtiofsd_bak` behind. Fine as a local workaround, not what I would send.

### Which I would pick

The join, but weakly. The patch has to be re-checked against `FindVirtiofsd` on every lima bump and
fails at build time when the candidate list moves; the join is packaging only and survives any
upstream refactor that keeps the prefix-scan shape. Against that, the patch is narrower: it touches
virtiofsd discovery and nothing else, which is exactly the objection I raised against my own change
above.

Both are workarounds for lima not looking on `PATH`. The upstream fix is for `FindVirtiofsd` to also
consider a `virtiofsd` resolved through `PATH` and read its descriptor from its own prefix, which
would make this package a one-line `--prefix PATH` addition. I am happy to open that lima issue and
send the patch, and to carry whichever of the two forms above you want in the meantime. Say the word
and I will push the substituteInPlace version.
