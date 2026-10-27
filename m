From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lycheeslicer: 7.6.6 -> 8.0.3
Date: Tue, 27 Oct 2026 22:29:55 +0000
Message-ID: <571796.c6455186659@nixpkgs.nixlore.dev>
In-Reply-To: <571796@nixpkgs.nixlore.dev>
References: <571796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571796#issuecomment-6455186659
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: On reflection I was being too harsh. It was wrong of me to jump to a conclusion just because of the "Push back" wording. I've kept Claude's feedback though because some of it might be actionable.

**Problems that will stop the app launching**

- `--ro-bind /etc/machine-id /var/lib/dbus/machine-id` makes bwrap abort if the host has no `/etc/machine-id`, as on systems that only have the legacy path. It would need to be `--ro-bind-try` at minimum.
- `for d in /var/lib/*` has no `nullglob`, so an empty or unreadable `/var/lib` passes a literal `/var/lib/*` to bwrap, which also aborts.

**Other problems**

- The tmpfs over `/var/lib` turns it into a snapshot taken at launch. Host changes afterwards are invisible, top-level writes are lost, and the host's `/var/lib/dbus` is always discarded.
- `extraBwrapArgs` relies on splicing a shell variable defined in `extraPreBwrapCmds`, which depends on an undocumented detail of the wrapper.
- `extraPreBwrapCmds` deletes and reinstalls a file in the user's `$HOME` on every launch, and also from the env's `shellHook`. Packages shouldn't change user state like this. It also discards user edits and ignores `$XDG_DATA_HOME`.
- Mode 444 doesn't stop the owner unlinking, renaming over or chmod-ing the file, so it may not prevent the app overwriting it.
- The package already ships a desktop entry handling `x-scheme-handler/lycheeslicer` with `Exec=lycheeslicer %U`, so it isn't clear why the extra handler is needed.
- I'd like to see evidence that Lychee reads only `/var/lib/dbus/machine-id`. `/etc/machine-id` is the canonical location, so if it's true, it's worth reporting upstream.
- The three symlinked desktop-file aliases have different IDs, so most launchers will list the app four times. The two new MIME types have no shared-mime-info definition, so they don't do anything.
- As the commits stand, `preload.c` would end up in master history (added in `d169e00`, removed in `f182896`), so this would need squashing.
- The PR description still describes the LD_PRELOAD shim.

**On the approach**

I don't think either fix belongs in the package wrapper. NixOS doesn't create `/var/lib/dbus/machine-id`, and that's host configuration. The tmpfiles symlink you mentioned is the right fix, and a small `programs.lycheeslicer` module is the idiomatic way to provide it. For the URL handler, it would be worth finding out whether the app can be told not to self-register. If it can't, documenting it and reporting it upstream seems better than rewriting files in users' home directories.

**Suggested way forward**

1. The version bump on its own (the 8.0.3 URL and hash), which I'm happy to approve.
2. machine-id as a separate PR, either a small module or a documented tmpfiles rule, ideally with strace output and an upstream report.
3. The OAuth handler as a separate PR, with some evidence of what the app does and why the packaged desktop entry isn't enough.
4. The desktop aliases and extra MIME types dropped, unless there's a reason for them.
