From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kivy: 2.3.1 -> 2.3.1-unstable-2026-07-11
Date: Wed, 15 Jul 2026 10:49:05 +0000
Message-ID: <541142.c4979706804@nixpkgs.nixlore.dev>
In-Reply-To: <541142@nixpkgs.nixlore.dev>
References: <541142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541142#issuecomment-4979706804
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply!

No, I’m not particularly looking to become a maintainer. I was just trying to fix Sideband, and that’s how I ended up here.

That said, it builds now, but it doesn’t run. :(
```
❯ NIXPKGS_ALLOW_UNFREE=1 nix run github:drupol/nixpkgs/push-mptrxxmuztqy#sideband --impure
Running Kivy on Python 3.14+ detected, checking compatibility patch...
Kivy already patched for Python 3.14 compatibility, continuing.
[WARNING] [Kivy        ] KIVY_DESKTOP_PATH_ID not set. If your application targets desktop platforms, set it to provide a user-friendly application name for directories. See https://kivy.org/doc/stable/guide/environment.html
[INFO   ] [Logger      ] Record log in /home/pol/.kivy/logs/kivy_26-07-15_0.txt
[INFO   ] [Kivy        ] v3.0.0.dev0
[INFO   ] [Kivy        ] Installed at "/nix/store/z76ixpqccg8nzk7hq6vnscad23yfrwf1-python3.14-kivy-2.3.1-unstable-2026-07-11/lib/python3.14/site-packages/kivy/__init__.py"
[INFO   ] [Python      ] v3.14.6 (main, Jun 10 2026, 10:03:53) [GCC 15.2.0]
[INFO   ] [Python      ] Interpreter at "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/bin/python3.14"
[INFO   ] [Logger      ] Purge log fired. Processing...
[INFO   ] [Logger      ] Purge finished!
[2026-07-15 12:48:09] [Warning]  Could not get display resolution: [Errno 2] No such file or directory: 'xrandr'
[2026-07-15 12:48:09] [Error]    An unhandled <class 'FileNotFoundError'> exception occurred: [Errno 2] No such file or directory: 'xrandr'
[2026-07-15 12:48:09] [Error]    Traceback (most recent call last):
  File "/nix/store/3bpr8jp4c4lc4l1f2d5av3z7w0yfshgp-sideband-1.9.7/lib/python3.14/site-packages/sbapp/main.py", line 51, in get_display_res
    cmd_xrandr = subprocess.Popen(["xrandr"], stdout=subprocess.PIPE)
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/subprocess.py", line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/subprocess.py", line 1990, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'xrandr'

[2026-07-15 12:48:09] [Notice]   Default scaling factor on this platform is unknown
[2026-07-15 12:48:09] [Notice]   Looking for scaling info in /home/pol/.config/sideband/app_storage/ui_scale
[2026-07-15 12:48:09] [Notice]   Looking for saved window configuration in /home/pol/.config/sideband/app_storage/ui_scale_windowcfg
[CRITICAL] [Window      ] Unable to find any valuable Window provider. Please enable debug logging (e.g. add -d if running from the command line, or change the log level in the config) and re-run your app to identify potential causes
x11 - ModuleNotFoundError: No module named 'kivy.core.window.window_x11'
  File "/nix/store/z76ixpqccg8nzk7hq6vnscad23yfrwf1-python3.14-kivy-2.3.1-unstable-2026-07-11/lib/python3.14/site-packages/kivy/core/__init__.py", line 304, in core_select_lib
    mod = importlib.__import__(name='{2}.{0}.{1}'.format(
        basemodule, modulename, base),
        globals=globals(),
        locals=locals(),
        fromlist=[modulename], level=0)
  File "<frozen importlib._bootstrap>", line 1485, in __import__
  File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1335, in _find_and_load_unlocked

[CRITICAL] [App         ] Unable to get a Window, abort.
```
Do you have a clue ?
