From: "romen" <romen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with wrapped bundle executables in general on macOS 27 Golden Gate
Date: Sun, 15 Nov 2026 18:33:21 +0000
Message-ID: <571894.c6899249085@nixpkgs.nixlore.dev>
In-Reply-To: <571894@nixpkgs.nixlore.dev>
References: <571894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571894#issuecomment-6899249085
X-GitHub-Login: romen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproducible on macOS 27.2.1 (26B131) with a different symptom: menu bar status items, not the PID.

With `flameshot` 15.0.0 from nixpkgs-unstable (e126e9e73c335158ff8279ac14d5f4afec153716, aarch64-darwin), the bundle executable is the `wrapQtAppsHook` binary wrapper that execs `.flameshot-wrapped`. On 27.2.1, `NSWorkspace` reports a valid PID for it, so the 27.2 fix holds, but when launched through LaunchServices (Finder/Spotlight/Raycast/`open`) the menu bar icon never appears. The process stays alive, and AppKit retries the status-item scene request every second:
```
[com.apple.FrontBoard:Common] Requesting scene <FBSScene: …; com.apple.appkit.status-items:…> from com.apple.MenuBarAgent.systemservices
[com.apple.FrontBoard:Common] Error creating <FBSScene: …>: BSServiceConnectionErrorDomain code 3 ("OperationFailed"); "XPC error received on message reply handler"
[com.apple.AppKit:StatusBar] scene activation failed: … "XPC error received on message reply handler"
```
The log attributes these to `.flameshot-wrapped`, the exec'd binary.

What I tested:

- Running the bundle's wrapper directly from a terminal, even with `env -i`: icon appears.
- `open` on the bundle in `/nix/store`: no icon.
- `open` on the home-manager copy in `~/Applications/Home Manager Apps`: no icon.
- Menu Bar → "Allow in the Menu Bar" is on, and there's no quarantine xattr.

The fix is the same as @eqyiel's and @reybok's: move `.flameshot-wrapped` back to `Contents/MacOS/flameshot`, put the wrapper's `QT_PLUGIN_PATH` and `XDG_DATA_DIRS` into `LSEnvironment` in `Info.plist`, ad-hoc re-sign, then `lsregister -f`. After that the icon appears when launched from Finder or Spotlight.

Repro:
```bash
app=/tmp/flameshot-wrapped.app
cp -RL "$(nix build --no-link --print-out-paths github:NixOS/nixpkgs/e126e9e73c335158ff8279ac14d5f4afec153716#flameshot)/Applications/flameshot.app" "$app"
chmod -R u+w "$app"
open -n "$app"; sleep 5
/usr/bin/log show --last 30s --style compact --predicate 'process CONTAINS "flameshot"' | grep -E 'StatusBar|status-items'
```
So 27.2 fixed the PID association, but menu-bar apps are still broken by wrapped bundle executables. That probably applies to any Qt app wrapped by `wrapQtAppsHook`, and to other tray apps wrapped with `wrapProgram`. Could this be reopened, or retitled as @reybok suggested to cover wrapped bundle executables in general? I'm happy to open a separate issue instead if that's preferred.

*Investigated with an AI assistant; I verified the results on my machine.*
