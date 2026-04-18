From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate-panel-with-applets: use structuredAttrs instead of passAsFile
Date: Sat, 18 Apr 2026 14:35:12 +0000
Message-ID: <502698.c4273910379@nixpkgs.nixlore.dev>
In-Reply-To: <502698@nixpkgs.nixlore.dev>
References: <502698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502698#issuecomment-4273910379
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:bow: Sorry, ~~I reverted the commit because~~ this breaks nixosTests.mate, do you mind taking a look?
```
machine: must succeed: xargs --null --max-args=1 echo < /proc/$(pgrep -xf mate-panel)/environ | grep 'MATE_PANEL_APPLETS_DIR' | grep 'mate-panel-with-applets'
machine: output: 
!!! Test "Check if various environment variables are set" failed with error: "command `xargs --null --max-args=1 echo < /proc/$(pgrep -xf mate-panel)/environ | grep 'MATE_PANEL_APPLETS_DIR' | grep 'mate-panel-with-applets'` failed (exit code 1)"
!!! Traceback (most recent call last):
!!!   File "<string>", line 24, in <module>
!!!     machine.succeed("xargs --null --max-args=1 echo < /proc/$(pgrep -xf mate-panel)/environ | grep 'MATE_PANEL_APPLETS_DIR' | grep 'mate-panel-with-applets'")
!!! 
!!! RequestedAssertionFailed: command `xargs --null --max-args=1 echo < /proc/$(pgrep -xf mate-panel)/environ | grep 'MATE_PANEL_APPLETS_DIR' | grep 'mate-panel-with-applets'` failed (exit code 1)
```
A faster way to check the change is probably `nix-build -A mate-panel-with-applets && cat ./result/bin/mate-panel` and search for the line starting with `--set 'MATE_PANEL_APPLETS_DIR`

----

- **Edit 1**: looks like nixpkgs-vet does not like the revert...
- **Edit 2**: Looks like disabling man output works for me, did it in #511162 for now.
