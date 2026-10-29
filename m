From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Allow jukebox mode to work
Date: Thu, 29 Oct 2026 13:20:07 +0000
Message-ID: <579919.c6497803095@nixpkgs.nixlore.dev>
In-Reply-To: <579919@nixpkgs.nixlore.dev>
References: <579919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579919#issuecomment-6497803095
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm weird, I'm using the interactive driver and this is what I'm seeing. I'll try to debug it a bit further:
```
| \ | |           (_)   | |
|  \| | __ ___   ___  __| |_ __ ___  _ __ ___   ___
| . ` |/ _` \ \ / / |/ _` | '__/ _ \| '_ ` _ \ / _ \
| |\  | (_| |\ V /| | (_| | | | (_) | | | | | |  __/
\_| \_/\__,_| \_/ |_|\__,_|_|  \___/|_| |_| |_|\___|
                           Version: 0.64.2 (v0.64.2)

INFO[0000] Loaded configuration                          file=/nix/store/gp49a64mjzkjw14zrlmm33c1f8dwxd39-navidrome.json
INFO[0000] All external integrations are DISABLED!
Enter new password (press enter with no password to cancel):
Confirm new password (press enter with no password to cancel):
INFO[0000] Successfully created user                     id=2FkAAoT4EkxsVnqA0r7dXT username=admin@test.com

!!! Traceback (most recent call last):
!!!   File "<string>", line 8, in <module>
!!!     machine.succeed("yes admin | navidrome-cli user create --admin --email admin@test.com --username admin@test.com")
!!!
!!! RequestedAssertionFailed: command `yes admin | navidrome-cli user create --admin --email admin@test.com --username admin@test.com` failed (exit code 1)
An exception has occurred, use %tb to see the full traceback.

SystemExit: 1

??? Warning (UserWarning): To exit: use 'exit', 'quit', or Ctrl-D.
    File "/nix/store/pv1v4ii8f6ynm7s9n4w70jklawqnzy0p-python3.14-ipython-9.16.1/lib/python3.14/site-packages/IPython/core/interactiveshell.py", line 3783****
```
So the cli at least reports that it successfully created the user but the command exited non-zero.

--edit--

ah there we go, the unending `admin` text by `yes` was a problem, just a printf is sufficient
```
    machine.succeed("printf 'admin\\nadmin\\n` | navidrome-cli user create --admin --email admin@test.com --username admin@test.com")
```
This had failed for me the first time I tried it but because I forgot to escape the `\` in `\n`.
