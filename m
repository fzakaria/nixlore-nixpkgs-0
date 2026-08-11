From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.22.8 -> 2.0.6
Date: Tue, 11 Aug 2026 17:49:01 +0000
Message-ID: <543611.c5256812376@nixpkgs.nixlore.dev>
In-Reply-To: <543611@nixpkgs.nixlore.dev>
References: <543611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543611#issuecomment-5256812376
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd. FileChooser should be bundled in with GTK:
https://github.com/Faugus/faugus-launcher/blob/88d9959105c7f69fbb012e3ee7d112462b275dce/faugus/migration.py#L392-L395
```py
        filechooser = new_file_chooser(
            dialog, "Select the backup destination", Gtk.FileChooserAction.SELECT_FOLDER,
            accept_label="Open", cancel_label="Cancel",
        )
```
Will re-test migration.

```sh
❯ faugus-launcher
Traceback (most recent call last):
  File "/nix/store/h1ql55yh9irni66i6y1m7g67w92f183f-faugus-launcher-2.0.6/lib/python3.14/site-packages/faugus/migration.py", line 392, in on_browse_clicked
    filechooser = new_file_chooser(
        dialog, "Select the backup destination", Gtk.FileChooserAction.SELECT_FOLDER,
        accept_label="Open", cancel_label="Cancel",
    )
  File "/nix/store/h1ql55yh9irni66i6y1m7g67w92f183f-faugus-launcher-2.0.6/lib/python3.14/site-packages/faugus/utils.py", line 580, in new_file_chooser
    from faugus.config_manager import ConfigManager
ImportError: cannot import name 'ConfigManager' from partially initialized module 'faugus.config_manager' (most likely due to a circular import) (/nix/store/h1ql55yh9irni66i6y1m7g67w92f183f-faugus-launcher-2.0.6/lib/python3.14/site-packages/faugus/config_manager.py)
```

I think this is an application error. It is pointing out a circular import as follows:
`migration.py -> utils.py -> config_manager.py -> utils.py`

---
An aside, but this function is also deprecated in GTK4: https://docs.gtk.org/gtk4/iface.FileChooser.html
