From: "kaesaecracker" <kaesaecracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container: flake build out-links relative .tmp, so concurrent builds in same cwd race
Date: Sun, 13 Sep 2026 10:39:52 +0000
Message-ID: <562850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562850
X-GitHub-Login: kaesaecracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When building a container from a flake, $systemPath is not set, so the out-link is a relative `.tmp`. Two container builds running concurrently in the same working directory thus race against each other. Container A ends up starting with the closure of container B.

I, a human, believe this to be an actual bug and hope this is not a slop report. "AI" was involved though, see bottom of "additional context".

### Steps to reproduce

[nixos-container-race-repro.sh](https://github.com/user-attachments/files/32158643/nixos-container-race-repro.sh) runs a modified copy of `buildFlake`. It swaps the actuall flake build with a trivial local derivation.
This probably makes the bug more likely to hit (inflating the numbers), but also makes it not need root, a separate flake or nspawn.
The reproduceer also works with a trivial nixpkgs#somepackage.
There's no forced timing, the builds are just started at the same moment.
I hope this change does not negate the test.
This may also be more likely to be hit on my specific device. I have 14 threads, but have to throttle my CPU to ~800MHz because of broken hardware.
```diff
--- nixos-container.pl:198
+++ reproducer
 sub buildFlake {
-    system("nix", "build", "-o", "$systemPath.tmp", @nixFlags, "--",
-           "$flake#nixosConfigurations.\"$flakeAttr\".config.system.build.toplevel") == 0
+    system("nix", "build", "-o", "$systemPath.tmp", @nixFlags, "--impure",
+           "--expr", $expr) == 0
         or die "$0: failed to build container from flake '$flake'\n";
     $systemPath = readlink("$systemPath.tmp") or die;
     unlink("$systemPath.tmp");
 }
```
The script takes a container count, because that matters a lot. With 5 concurrent container builds, 10/10 runs or 24/50 containers overall got the incorrect closure. With two containers its still 9/25 runs.

### Expected behaviour

Multiple possible correct behaviors depending on what nixos-containers promises. The minimum for me would be that unrelated builds (not for the same container name) do not race with each other.

Potential "good" behaviors:
- --print-output-paths: instead of out-linking, get the path on stdout and use that directly (this is what I do not to work around the bug). But: today's leaked `.tmp` does, by accident, keep the closure gc-rooted between the build and `nix-env --set`. That gap is milliseconds and `nix-env --set` roots it properly afterwards, so you'd only lose to a `nix-collect-garbage` landing exactly in between. I am not sure how realistic that would be, but this is about a race condition so maybe that makes it a non starter?
- out-link to a tempdir: building the same container twice still races (but is probably user error?)
- per-container lock/dir: like the existing global flock for name allocation. Building to something like `$gcRootsDir/system` (requires moving the initialization) would be per-container rather than per-cwd, absolute so it no longer depends on where the command was run from, and would keep a real GC root in the directory meant for exactly that.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I periodically rebuild a handful of containers in parallel from one flake with bumped revisions, and I've had a container come up running a different container's system closure at least three times two weeks.

`pkgs/by-name/ni/nixos-container/nixos-container.pl`
```perl
my $systemPath;                                  # :68  — undef
    "system-path=s" => \$systemPath,             # :105 — only the CLI flag sets it

sub buildFlake {                                 # :198
    system("nix", "build", "-o", "$systemPath.tmp", @nixFlags, "--",
           "$flake#nixosConfigurations.\"$flakeAttr\".config.system.build.toplevel") == 0
        or die "$0: failed to build container from flake '$flake'\n";
    $systemPath = readlink("$systemPath.tmp") or die;
    unlink("$systemPath.tmp");
}
```
If you didn't pass `--system-path`, `$systemPath` is still undef here — it only gets a value on the line *after* the build. So `"$systemPath.tmp"` is just `.tmp`: an out-link in whatever directory you happened to run from, and the same name for every container.

Two runs sharing a cwd then step on each other:
```
A: nix build -o .tmp   → .tmp → /nix/store/…-A
B: nix build -o .tmp   → .tmp → /nix/store/…-B   (clobbers A's link)
A: readlink(".tmp")    → /nix/store/…-B
A: nix-env -p <A's profile> --set /nix/store/…-B
```
and A ends up activating B's closure.

The window itself is small: `nix build` writes the out-link, spends a few ms on teardown before `system()` returns, and `readlink` follows immediately — so the exposure is "nix wrote the symlink" to "perl read it".
What has to collide is the *finish* times. Logging both processes' completion times and sorting by how far apart they landed:
```
corrupted : 2 trials, finish-time delta 2.1 ms avg
clean     : 28 trials, finish-time delta 46.7 ms avg (min 4.6)
```
I think the finish times on my actual machine are highly correlated because the closures are near identical, so pretty much everythig should be cached.

### small things on the side

These are not the point of the issue and have the lowest confidence, so feel free to skip.

#### Warnings

The file has `use strict;` but not `use warnings;`. With warnings on, this prints `Use of uninitialized value $systemPath in concatenation` on every single flake build. I dont know how reliable those warnings are and don't know if this was considered before.

#### Tests

The `--flake` path also has no test coverage at all: `passthru.tests` wires up five (`containers-imperative`, `-ip`, `-tmpfs`, `-ephemeral`, `-unified-hierarchy`) and none of them pass `--flake`. I'm not confident I could write a NixOS VM test for this properly, because catching this specific bug would require multiple concurrent runs.

#### --flake and --system-path in combination

Passing `--flake` *and* `--system-path` together makes `buildFlake` write the out-link to `<store-path>.tmp` inside `/nix/store` (probably hard failure). The system path would also be overwritten by the flake logic.
I have not confirmed this, but if the combination is unexpected, there should probably be a parameter usage error?
```perl
if (defined $configFile and defined $extraConfig) {
    die "--config and --config-file are mutually incompatible. " .
        "Please define one or the other, but not both";
}
```
### disclosure per automation/AI policy

I hit this bug on my own host and worked out roughly where it was coming from. Finding the exact lines in the perl script, the reproducer, the timing measurements and drafts of this writeup were produced with Claude Opus 5. I've run the reproducer myself and checked the claims here against the source, but I am not confident in my code base knowledge. I read and tested whatever I put my name on.
I'm a developer, but Perl isn't a language I know well, so a potential pr by me would probably also be drafted by AI then edited (with Assisted-by per guidelines).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.10-zen1, NixOS, 26.05 (Yarara), 26.05.20260911.21a67dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/muede/.config/nix/nix.conf:/nix/store/dnk73i88vnh4srizdbwqngacmjz56m7q-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/muede/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/muede/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/muede/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/muede/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cnxvary2qb8gcn0nynillancxfiscp6b-lix-2.95.2/share`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/i2wrp0fbhvysy6bcanmwn6smd3jw938f-source`

### Notify maintainers

there are no maintainers declared in the package.nix or the package search.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562850
