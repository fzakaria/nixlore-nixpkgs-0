From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cine: init at 1.0.9
Date: Sun, 22 Feb 2026 09:30:21 +0000
Message-ID: <492664.c3940577828@nixpkgs.nixlore.dev>
In-Reply-To: <492664@nixpkgs.nixlore.dev>
References: <492664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492664#issuecomment-3940577828
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It quits with this:
```
Traceback (most recent call last):
  File "/nix/store/i7sv2s92fkjsynywn8mikky420jq0dhv-cine-1.0.9/share/cine/cine/main.py", line 264, in _on_window_removed
    win.mpv.quit()
    ~~~~~~~~~~~~^^
  File "/nix/store/6vhnks715zgzy9f1kng4a2487z0dy5x9-python3.13-mpv-1.0.7/lib/python3.13/site-packages/mpv.py", line 1378, in quit
    self.command('quit', code)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/6vhnks715zgzy9f1kng4a2487z0dy5x9-python3.13-mpv-1.0.7/lib/python3.13/site-packages/mpv.py", line 1237, in command
    _mpv_command_node(self.handle, ppointer, out)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6vhnks715zgzy9f1kng4a2487z0dy5x9-python3.13-mpv-1.0.7/lib/python3.13/site-packages/mpv.py", line 142, in raise_for_ec
    raise ex
ValueError: ('Invalid value for mpv parameter', -4, (<MpvHandle object at 0x7ffb2b56e6d0>, <mpv.LP_MpvNode object at 0x7ffb2b5d0050>, <mpv.LP_MpvNode object at 0x7ffb2b5aff50>))
```
but looks like a problem with `python3Packages.mpv`. Otherwise okay.

Also found a small bug: when opening a folder and jumping to an unplayable file (for example, not a video), the whole folder closes. Ideally it should only scan for videos.
```
File error path: archive:///home/aleksana/Downloads/Telegram Desktop/all.zip|/backend-service/app.py
File error path: None
```
