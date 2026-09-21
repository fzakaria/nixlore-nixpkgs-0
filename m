From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helixnotes: init at 1.3.6
Date: Mon, 21 Sep 2026 16:09:59 +0000
Message-ID: <565459.c5763646930@nixpkgs.nixlore.dev>
In-Reply-To: <565459@nixpkgs.nixlore.dev>
References: <565459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565459#issuecomment-5763646930
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565459`
Commit: `700a90ff2d3a351f94cd5853e26889877ded2d6b`

---
### `x86_64-linux`

  ✅ 1 package built:

- helixnotes

---

Built on x86_64-linux via a remote builder. Couldn't use the GUI — it's a GTK/WebKit app and my builder is headless; so I verified the output tree instead:

- `bin/helixnotes` plus `bin/.helixnotes-wrapped`, so `wrapGAppsHook3` applied
- `share/applications/HelixNotes.desktop` and icons at 32x32/128x128/256x256@2, installed by `cargo-tauri.hook`'s deb bundling — `desktop-file-validate` passes clean
- License matches the AGPLv3 text shipped in the tag

The package itself looks good: `__structuredAttrs` set, `mainProgram` matches the real binary, `--replace-fail` on the libappindicator path so a bump fails loudly, and the updater is disabled in `tauri.conf.json`. Omitting `versionCheckHook` is correct — the app initializes the GTK event loop before parsing args, so it panics on `--version` rather than printing one.

Two recommendations, none blocking:

- `meta.changelog` could point at `https://gitlab.com/ArkHost/HelixNotes/-/releases/v${finalAttrs.version}` — upstream publishes per-tag release notes.
- Consider `passthru.updateScript = nix-update-script { };`.
