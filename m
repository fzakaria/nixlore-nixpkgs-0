From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Tue, 17 Feb 2026 15:02:01 +0000
Message-ID: <478865.r3814301853@nixpkgs.nixlore.dev>
In-Reply-To: <478865@nixpkgs.nixlore.dev>
References: <478865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478865#pullrequestreview-3814301853
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I'm not able to replicate You need to enable JavaScript to run this app.

same here

---

> The Electron Security Warning I do see on i3.

same, but I think this is a red herring. Note the
> This warning will not show up
once the app is packaged.

at the end. I think this is because the way we are packaging this application on nixpkgs is not considered official packaging from the point of "electron" and it shows development-mode warnings.

---

> I also get an identical Failed to move item to trash on i3. Also, the unable-to-delete projects reappear when relaunching the application. Finding a fix for this might be beyond me, but I hope not!

Notice that:
> LaunchProcess: failed to execvp:
> gio
> Error while deleting story: Error: Failed to move item to trash

Which means the application needed `gio` executable but couldn't find it. This was not the case for me, as I had it available globally for some reason:
```bash
❯ which gio
/home/ilkecan/.nix-profile/bin/gio
```
and trashing was working as expected.

But I was able to reproduce your experience with `PATH= /run/current-system/sw/bin/nix run -f . twinejs` and then confirmed that adding `glib` to `PATH` using `--prefix` resolved the problem.

---

Also moved `meta` outside the `let` block and made it depend on `finalAttrs.version` instead of `version` from the let block, which is static. This allows `meta` to have correct values (`downloadPage`, `changelog`) when the `version` is overriden:
```nix
nix-repl> (pkgs.twinejs.overrideAttrs(_: {version = "2.11.2"; src=null;})).meta.changelog
"https://twinery.org/reference/en/release-notes/2-11.html#2112"
```
