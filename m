From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issues with wrapped bundle executables in general on macOS 27 Golden Gate
Date: Thu, 08 Oct 2026 22:10:27 +0000
Message-ID: <571894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571894
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update (2026-12-04): the issue I originally described here seems to have been resolved since 27.2, but as @romen reported  (https://github.com/NixOS/nixpkgs/issues/571894#issuecomment-6899249085) there seem to be similar issues with wrapped applications in general which can be worked around in the same way, so I'm re-opening this issue.

Original text below.

### Nixpkgs version

- Stable (26.05)

### Describe the bug

On macOS 27 Golden Gate, wrapping the GUI executable in `Emacs.app` appears to cause LaunchServices to lose its association with the running Emacs process shortly after launch.

The application initially appears in `NSWorkspace` with a valid PID, for example:
```text
PID=5955 policy=0 bundle=org.gnu.Emacs
```
but shortly afterward the same `NSRunningApplication` entry changes to:
```text
PID=-1 policy=0 bundle=org.gnu.Emacs
```
while Emacs itself remains running and its windows remain visible.

The user-visible effects are:

- Emacs cannot be switched to using Command-Tab
- [Rectangle](https://rectangleapp.com/) cannot manage its windows (for example, snapping Emacs.app to left half of the screen is not possible using either the keyboard shortcuts or menu)
- `NSRunningApplication` no longer exposes the running Emacs PID.

Launching the raw, unwrapped Nix-built `Emacs.app` directly works normally and continues to report a real PID.

I originally encountered this with `emacsWithPackages`, which wraps the GUI executable in order to establish `EMACSLOADPATH` / `EMACSNATIVELOADPATH` before starting Emacs.

To isolate the problem, I reduced it to a minimal native C launcher whose only job is to `execv()` the original Emacs GUI executable.

I can reproduce the wrapped behavior with both Emacs 30 from nixpkgs 26.05 and Emacs 31 from nixpkgs unstable, so it does not appear to be specific to the unstable Emacs build. And I haven't seen this issue before updating to macOS 27 Golden Gate (I no longer have a machine with an older OS version to test on though).

Since `execv()` preserves the process ID, the transition from a valid PID to `PID=-1` is not explained by spawning a replacement process. LaunchServices initially knows the correct PID and then appears to lose the application/process association asynchronously.

Reproduced with both:

- Stable 26.05 (`nixpkgs-26.05-darwin`), revision e49322d1ec25b45f7c587c5fd69ac826d1a57dbc
- Unstable, revision c9fe7d12cd78d1adcd12dd15e24432dde5b155a0

### Steps to reproduce

I used the following four scripts to compare:

nixpkgs 26.05 / Emacs 30 / unwrapped
```sh
#!/usr/bin/env bash
#
# Expected output: something like this
#
# 01: PID=5168 policy=0 bundle=org.gnu.Emacs
# 02: PID=5168 policy=0 bundle=org.gnu.Emacs
# 03: PID=5168 policy=0 bundle=org.gnu.Emacs
# 04: PID=5168 policy=0 bundle=org.gnu.Emacs
# 05: PID=5168 policy=0 bundle=org.gnu.Emacs
# 06: PID=5168 policy=0 bundle=org.gnu.Emacs
# 07: PID=5168 policy=0 bundle=org.gnu.Emacs
# 08: PID=5168 policy=0 bundle=org.gnu.Emacs
# 09: PID=5168 policy=0 bundle=org.gnu.Emacs
# 10: PID=5168 policy=0 bundle=org.gnu.Emacs
# 11: PID=5168 policy=0 bundle=org.gnu.Emacs
# 12: PID=5168 policy=0 bundle=org.gnu.Emacs
# 13: PID=5168 policy=0 bundle=org.gnu.Emacs
# 14: PID=5168 policy=0 bundle=org.gnu.Emacs
# 15: PID=5168 policy=0 bundle=org.gnu.Emacs
# 16: PID=5168 policy=0 bundle=org.gnu.Emacs
# 17: PID=5168 policy=0 bundle=org.gnu.Emacs
# 18: PID=5168 policy=0 bundle=org.gnu.Emacs
# 19: PID=5168 policy=0 bundle=org.gnu.Emacs
# 20: PID=5168 policy=0 bundle=org.gnu.Emacs

set -euo pipefail

rev="e49322d1ec25b45f7c587c5fd69ac826d1a57dbc" # nixpkgs-26.05-darwin
app="/tmp/Emacs-control.app"

raw="$(
  nix build --no-link --print-out-paths \
    "github:NixOS/nixpkgs/$rev#emacs30"
)/Applications/Emacs.app"

# Start from a clean state on every run.
killall Emacs 2>/dev/null || true
rm -rf "$app"

# Copy the raw app unchanged.
cp -RL "$raw" "$app"
chmod -R u+w "$app"

open -n "$app"

for i in {1..20}; do
  printf '%02d: ' "$i"

  osascript -l JavaScript <<'EOF'
ObjC.import('AppKit')

for (const app of $.NSWorkspace.sharedWorkspace.runningApplications.js) {
  if (app.bundleIdentifier.js === 'org.gnu.Emacs') {
    console.log(
      `PID=${app.processIdentifier} ` +
      `policy=${app.activationPolicy} ` +
      `bundle=${app.bundleIdentifier.js}`
    )
  }
}
EOF

  sleep 0.25
done
```
nixpkgs 26.05 / Emacs 30 / wrapped
```sh
#!/usr/bin/env bash
#
# Expected output: something like this
#
# 01: PID=4615 policy=0 bundle=org.gnu.Emacs
# 02: PID=4615 policy=0 bundle=org.gnu.Emacs
# 03: PID=4615 policy=0 bundle=org.gnu.Emacs
# 04: PID=4615 policy=0 bundle=org.gnu.Emacs
# 05: PID=4615 policy=0 bundle=org.gnu.Emacs
# 06: PID=4615 policy=0 bundle=org.gnu.Emacs
# 07: PID=4615 policy=0 bundle=org.gnu.Emacs
# 08: PID=-1 policy=0 bundle=org.gnu.Emacs
# 09: PID=-1 policy=0 bundle=org.gnu.Emacs
# 10: PID=-1 policy=0 bundle=org.gnu.Emacs
# 11: PID=-1 policy=0 bundle=org.gnu.Emacs
# 12: PID=-1 policy=0 bundle=org.gnu.Emacs
# 13: PID=-1 policy=0 bundle=org.gnu.Emacs
# 14: PID=-1 policy=0 bundle=org.gnu.Emacs
# 15: PID=-1 policy=0 bundle=org.gnu.Emacs
# 16: PID=-1 policy=0 bundle=org.gnu.Emacs
# 17: PID=-1 policy=0 bundle=org.gnu.Emacs
# 18: PID=-1 policy=0 bundle=org.gnu.Emacs
# 19: PID=-1 policy=0 bundle=org.gnu.Emacs
# 20: PID=-1 policy=0 bundle=org.gnu.Emacs

set -euo pipefail

rev="e49322d1ec25b45f7c587c5fd69ac826d1a57dbc" # nixpkgs-26.05-darwin
app="/tmp/Emacs-exec-test.app"

raw="$(
  nix build --no-link --print-out-paths \
    "github:NixOS/nixpkgs/$rev#emacs30"
)/Applications/Emacs.app"

# Start from a clean state on every run.
killall Emacs 2>/dev/null || true
rm -rf "$app"

cp -RL "$raw" "$app"
chmod -R u+w "$app"

# Preserve the original Emacs GUI executable.
mv \
  "$app/Contents/MacOS/Emacs" \
  "$app/Contents/MacOS/Emacs.real"

# Replace CFBundleExecutable with a tiny native launcher.
cat >/tmp/emacs-launcher.c <<'EOF'
#include <unistd.h>
#include <stdio.h>

int main(int argc, char **argv)
{
    const char *target =
        "/tmp/Emacs-exec-test.app/Contents/MacOS/Emacs.real";

    argv[0] = (char *)target;

    execv(target, argv);

    perror("execv");
    return 127;
}
EOF

clang \
  -o "$app/Contents/MacOS/Emacs" \
  /tmp/emacs-launcher.c

open -n "$app"

for i in {1..20}; do
  printf '%02d: ' "$i"

  osascript -l JavaScript <<'EOF'
ObjC.import('AppKit')

for (const app of $.NSWorkspace.sharedWorkspace.runningApplications.js) {
  if (app.bundleIdentifier.js === 'org.gnu.Emacs') {
    console.log(
      `PID=${app.processIdentifier} ` +
      `policy=${app.activationPolicy} ` +
      `bundle=${app.bundleIdentifier.js}`
    )
  }
}
EOF

  sleep 0.25
done

echo
ps -axo pid,ppid,comm,args | grep '[E]macs' || true
```
nixpkgs unstable / Emacs 31 / unwrapped
```sh
#!/usr/bin/env bash
#
# Expected output: something like this
#
# 01: PID=5625 policy=0 bundle=org.gnu.Emacs
# 02: PID=5625 policy=0 bundle=org.gnu.Emacs
# 03: PID=5625 policy=0 bundle=org.gnu.Emacs
# 04: PID=5625 policy=0 bundle=org.gnu.Emacs
# 05: PID=5625 policy=0 bundle=org.gnu.Emacs
# 06: PID=5625 policy=0 bundle=org.gnu.Emacs
# 07: PID=5625 policy=0 bundle=org.gnu.Emacs
# 08: PID=5625 policy=0 bundle=org.gnu.Emacs
# 09: PID=5625 policy=0 bundle=org.gnu.Emacs
# 10: PID=5625 policy=0 bundle=org.gnu.Emacs
# 11: PID=5625 policy=0 bundle=org.gnu.Emacs
# 12: PID=5625 policy=0 bundle=org.gnu.Emacs
# 13: PID=5625 policy=0 bundle=org.gnu.Emacs
# 14: PID=5625 policy=0 bundle=org.gnu.Emacs
# 15: PID=5625 policy=0 bundle=org.gnu.Emacs
# 16: PID=5625 policy=0 bundle=org.gnu.Emacs
# 17: PID=5625 policy=0 bundle=org.gnu.Emacs
# 18: PID=5625 policy=0 bundle=org.gnu.Emacs
# 19: PID=5625 policy=0 bundle=org.gnu.Emacs
# 20: PID=5625 policy=0 bundle=org.gnu.Emacs

set -euo pipefail

rev="c9fe7d12cd78d1adcd12dd15e24432dde5b155a0" # nixpkgs-unstable
app="/tmp/Emacs-control.app"

raw="$(
  nix build --no-link --print-out-paths \
    "github:NixOS/nixpkgs/$rev#emacs31"
)/Applications/Emacs.app"

# Start from a clean state on every run.
killall Emacs 2>/dev/null || true
rm -rf "$app"

# Copy the raw app unchanged.
cp -RL "$raw" "$app"
chmod -R u+w "$app"

open -n "$app"

for i in {1..20}; do
  printf '%02d: ' "$i"

  osascript -l JavaScript <<'EOF'
ObjC.import('AppKit')

for (const app of $.NSWorkspace.sharedWorkspace.runningApplications.js) {
  if (app.bundleIdentifier.js === 'org.gnu.Emacs') {
    console.log(
      `PID=${app.processIdentifier} ` +
      `policy=${app.activationPolicy} ` +
      `bundle=${app.bundleIdentifier.js}`
    )
  }
}
EOF

  sleep 0.25
done
```
nixpkgs unstable / Emacs 31 / wrapped
```sh
#!/usr/bin/env bash
#
# Expected output: something like this
#
# 01: PID=5955 policy=0 bundle=org.gnu.Emacs
# 02: PID=5955 policy=0 bundle=org.gnu.Emacs
# 03: PID=-1 policy=0 bundle=org.gnu.Emacs
# 04: PID=-1 policy=0 bundle=org.gnu.Emacs
# 05: PID=-1 policy=0 bundle=org.gnu.Emacs
# 06: PID=-1 policy=0 bundle=org.gnu.Emacs
# 07: PID=-1 policy=0 bundle=org.gnu.Emacs
# 08: PID=-1 policy=0 bundle=org.gnu.Emacs
# 09: PID=-1 policy=0 bundle=org.gnu.Emacs
# 10: PID=-1 policy=0 bundle=org.gnu.Emacs
# 11: PID=-1 policy=0 bundle=org.gnu.Emacs
# 12: PID=-1 policy=0 bundle=org.gnu.Emacs
# 13: PID=-1 policy=0 bundle=org.gnu.Emacs
# 14: PID=-1 policy=0 bundle=org.gnu.Emacs
# 15: PID=-1 policy=0 bundle=org.gnu.Emacs
# 16: PID=-1 policy=0 bundle=org.gnu.Emacs
# 17: PID=-1 policy=0 bundle=org.gnu.Emacs
# 18: PID=-1 policy=0 bundle=org.gnu.Emacs
# 19: PID=-1 policy=0 bundle=org.gnu.Emacs
# 20: PID=-1 policy=0 bundle=org.gnu.Emacs

set -euo pipefail

rev="c9fe7d12cd78d1adcd12dd15e24432dde5b155a0" # nixpkgs-unstable
app="/tmp/Emacs-exec-test.app"

raw="$(
  nix build --no-link --print-out-paths \
    "github:NixOS/nixpkgs/$rev#emacs31"
)/Applications/Emacs.app"

# Start from a clean state on every run.
killall Emacs 2>/dev/null || true
rm -rf "$app"

cp -RL "$raw" "$app"
chmod -R u+w "$app"

# Preserve the original Emacs GUI executable.
mv \
  "$app/Contents/MacOS/Emacs" \
  "$app/Contents/MacOS/Emacs.real"

# Replace CFBundleExecutable with a tiny native launcher.
cat >/tmp/emacs-launcher.c <<'EOF'
#include <unistd.h>
#include <stdio.h>

int main(int argc, char **argv)
{
    const char *target =
        "/tmp/Emacs-exec-test.app/Contents/MacOS/Emacs.real";

    argv[0] = (char *)target;

    execv(target, argv);

    perror("execv");
    return 127;
}
EOF

clang \
  -o "$app/Contents/MacOS/Emacs" \
  /tmp/emacs-launcher.c

open -n "$app"

for i in {1..20}; do
  printf '%02d: ' "$i"

  osascript -l JavaScript <<'EOF'
ObjC.import('AppKit')

for (const app of $.NSWorkspace.sharedWorkspace.runningApplications.js) {
  if (app.bundleIdentifier.js === 'org.gnu.Emacs') {
    console.log(
      `PID=${app.processIdentifier} ` +
      `policy=${app.activationPolicy} ` +
      `bundle=${app.bundleIdentifier.js}`
    )
  }
}
EOF

  sleep 0.25
done

echo
ps -axo pid,ppid,comm,args | grep '[E]macs' || true
```
The important distinction in both wrapped tests is only:
```text
working:
CFBundleExecutable = Emacs GUI executable

failing:
CFBundleExecutable = tiny native launcher
                     -> execv(Emacs GUI executable)
```
### Expected behaviour

When the wrapped Emacs.app is opened

- `NSWorkspace` should continue to expose the running PID
- It should be possible to switch to the Emacs window using Command-Tab
- accessibility/window-management applications such as Rectangle should be able to manage its windows

### Screenshots

_No response_

### Relevant log output

For the wrapped Emacs tests the PID is reported correctly and then changes to `-1`:
```console
01: PID=4615 policy=0 bundle=org.gnu.Emacs
02: PID=4615 policy=0 bundle=org.gnu.Emacs
03: PID=4615 policy=0 bundle=org.gnu.Emacs
04: PID=4615 policy=0 bundle=org.gnu.Emacs
05: PID=4615 policy=0 bundle=org.gnu.Emacs
06: PID=4615 policy=0 bundle=org.gnu.Emacs
07: PID=4615 policy=0 bundle=org.gnu.Emacs
08: PID=-1 policy=0 bundle=org.gnu.Emacs
...
20: PID=-1 policy=0 bundle=org.gnu.Emacs

```
For the unwrapped Emacs the PID remains valid across the polling period.

### Additional context

Normally I use `emacsWithPackages` which uses `makeBinaryWrapper` (so it can set `EMACSLOADPATH` and `EMACSNATIVELOADPATH` before executing Emacs). As far as I understand the `emacsWithPackages` derivation, the "steps to reproduce" here do the equivalent thing and isolate the problem to the binary being wrapped.

I also tried replacing makeBinaryWrapper with a shell script wrapper, and codesigning the wrapped app, neither helped.

As a workaround for I'm injecting the package environment setup into the app's `Info.plist` using `LSEnvironment`:
```xml
<key>LSEnvironment</key>
<dict>
  <key>EMACSLOADPATH</key>
  <string>/nix/store/...-emacs-packages-deps/share/emacs/site-lisp:</string>

  <key>EMACSNATIVELOADPATH</key>
  <string>/nix/store/...-emacs-packages-deps/share/emacs/native-lisp:</string>
</dict>
```
That seems to work, as in Nix-provided Elisp and native-lisp packages remain available.
I'm not sure if this is reliable, it seems like LaunchServices registration like this is stateful and sometimes requires unregistering/re-registering the app  with`lsregister -u` and `lsregister -f` in order to get macOS to notice changes to the plist.

This may be related to the macOS 27 / LaunchServices issues tracked in #559515, but I'm not sure.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/i2nc23ldzl91njwqwgci4fpw65hlm632-nixpkgs/nixpkgs`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@NixOS/darwin-core

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571894
