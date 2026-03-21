From: "RiversJin" <RiversJin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris-unwrapped: 0.5.20 -> 0.5.22
Date: Sat, 21 Mar 2026 09:47:23 +0000
Message-ID: <495418.c4102966772@nixpkgs.nixlore.dev>
In-Reply-To: <495418@nixpkgs.nixlore.dev>
References: <495418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495418#issuecomment-4102966772
X-GitHub-Login: RiversJin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Wayland cursor bug in Lutris 0.5.22 (FHS + Wayland)

When running Lutris 0.5.22 inside the NixOS FHS wrapper on KDE Plasma Wayland, `Gdk.Cursor.new_from_name()` returns `NULL` and causes repeated error popups:

```
TypeError: constructor returned NULL

File "lutris/gui/widgets/sidebar.py", line 413, in _on_enter
    window.set_cursor(Gdk.Cursor.new_from_name(widget.get_display(), "pointer"))
```

**Root cause**: In the bwrap/FHS sandbox, `wl_cursor_theme_load` can't find the cursor theme that KWin advertises (e.g. Breeze), because the sandbox only has Adwaita. Lutris doesn't check for `NULL` before passing the result to `set_cursor()`.

**Workaround patch** (can be added to the nixpkgs packaging):

```nix
lutris-unwrapped.overrideAttrs (old: {
  postPatch = (old.postPatch or "") + ''
    sed -i 's/window.set_cursor(Gdk.Cursor.new_from_name(widget.get_display(), "pointer"))/cursor = Gdk.Cursor.new_from_name(widget.get_display(), "pointer"); window.set_cursor(cursor) if cursor else None/' \
      lutris/gui/widgets/sidebar.py
  '';
});
```

This should probably also be reported upstream at https://github.com/lutris/lutris.
