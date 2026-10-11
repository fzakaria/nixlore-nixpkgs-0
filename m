From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geeqie: 2.9 -> 3.3
Date: Sun, 11 Oct 2026 07:41:37 +0000
Message-ID: <572606.c6106778333@nixpkgs.nixlore.dev>
In-Reply-To: <572606@nixpkgs.nixlore.dev>
References: <572606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572606#issuecomment-6106778333
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for picking this up! Built it on x86_64-linux, all optional features get detected and `geeqie --version` reports 3.3 GTK4. A few things before merging:

- `libchamplain_libsoup3`, `clutter-gtk` and `gspell` can go. 3.3 uses libshumate and libspelling instead, so meson never looks for the old ones. They still end up in the runtime closure though, because wrapGAppsHook4 writes their paths into the `bin/geeqie` wrapper.
- Please use `ffmpeg-headless` instead of `ffmpeg`. geeqie only links libavformat and libavutil, and ffmpegthumbnailer already pulls in the headless build, so right now the closure has both.
- `intltool` is unused, nothing in the 3.3 source references it.
- This one is breaking for users: all `--action` parameters changed, shortcuts and config get converted on first start (one way, the old file is kept as a backup), and 3.2 removed standalone collection windows. So the release notes box is right, but the entry is missing. Something like this in `doc/release-notes/rl-2611.section.md`:

  ```markdown
  - `geeqie` has been updated to 3.3, which ports it from GTK3 to GTK4. All `--action` command-line parameters have changed and some default shortcuts now follow GNOME conventions. On first start, shortcuts and `geeqierc.xml` are converted one way, and the old file is kept as a backup. Standalone collection windows were removed in 3.2. See the [upstream NEWS](https://github.com/BestImageViewer/geeqie/blob/v3.3/NEWS).
  ```

Optional, since it predates this PR: `geeqie-exif-datetime-to-file` is the only plugin script without a PATH fix in `postInstall`. It needs `exiv2`, `exiftool` and `zenity`, same pattern as the others.

I tested all of the above together on top of your commit. It builds, and the closure drops from 1381 to 1339 MiB.

Disclosure: I used Claude Code (Claude Opus 5.5) for parts of this review (test builds, closure analysis, drafting this comment). I went through the findings myself.
