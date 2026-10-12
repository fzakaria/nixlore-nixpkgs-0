From: "reybok" <reybok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with wrapped bundle executables in general on macOS 27 Golden Gate
Date: Mon, 12 Oct 2026 13:32:49 +0000
Message-ID: <571894.c6125324936@nixpkgs.nixlore.dev>
In-Reply-To: <571894@nixpkgs.nixlore.dev>
References: <571894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571894#issuecomment-6125324936
X-GitHub-Login: reybok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here on macOS 27.0.1 (26A434), and it isn't specific to Emacs. Every app whose `Contents/MacOS` executable is a `wrapProgram` wrapper gets pid -1 when launched through LaunchServices. I've seen it with kitty and logseq; firefox's bundle has the same wrapper shape. `writeDarwinBundle` launchers are affected too: t3code's bundle hands off to `bin/`. With AeroSpace the symptom is that the windows are never managed, and `aerospace list-apps` doesn't list the app at all. Starting the same apps from a terminal works fine.

Quick repro with kitty:
```sh
app=/tmp/kitty-wrapped.app
cp -RL "$(nix build --no-link --print-out-paths nixpkgs#kitty)/Applications/kitty.app" "$app"
chmod -R u+w "$app"
open -n "$app"; sleep 10
osascript -l JavaScript -e 'ObjC.import("AppKit"); const apps = $.NSWorkspace.sharedWorkspace.runningApplications; const out = []; for (let i = 0; i < apps.count; i++) { const app = apps.objectAtIndex(i); out.push(app.processIdentifier + " " + ObjC.unwrap(app.bundleIdentifier)); } out.join("\n")' | grep kitty
# -> -1 net.kovidgoyal.kitty
```
One more data point to go with your `execv` launcher: it doesn't matter where the exec'd binary lives. A throwaway bundle whose executable is a script exec'ing an Electron binary *inside the same bundle* also drops out of `aerospace list-apps`. Only making the real binary the bundle executable avoids it.

I'm using the same workaround as you, generalised. For a `wrapProgram`'d bundle, I put `.foo-wrapped` back under the executable's name and translate the wrapper's `--set`/`--set-default`/`--prefix`/`--suffix` into `LSEnvironment`, which works for kitty and logseq. That can't express `--add-flags` or `--run`, and `writeDarwinBundle` needs a real bundle around the binary instead. Since this hits every wrapped bundle, it might be worth retitling this issue, or handling bundle executables in the darwin wrapping helpers generally.

It may well be an Apple bug rather than a deliberate change: tools that look up apps by pid report Xcode and Parsec with pid -1 on macOS 27 too ([transom#22](https://github.com/aydinmrnv/transom/pull/22)), and [BetterCmdTab#225](https://github.com/rokartur/BetterCmdTab/pull/225) works around it by recovering the pid from the process table. Same behaviour outside Nix: [panelsolver#315](https://github.com/pandorobo11/panelsolver/pull/315), [codex#49656](https://github.com/openai/codex/issues/49656).

_Investigated and drafted with an AI assistant (Claude Code); I reviewed it before posting._
