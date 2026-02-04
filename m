From: "aurelivia" <aurelivia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Wed, 04 Feb 2026 21:28:25 +0000
Message-ID: <485123.c3849834732@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3849834732
X-GitHub-Login: aurelivia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, *a* solution to this is to just tell UWSM to launch the relevant WM directly, instead of looking for a desktop file, so instead of something like
```nix
programs.uwsm.waylandCompositors.niri = {
  # ...
  binPath = "/run/current-system/sw/bin/niri";
  extraArgs = [ "--session" ];
};
```
which is then launched via `uwsm start niri-uwsm.desktop`, one can just do
```
uwsm start -F -- /run/current-system/sw/bin/niri --session
```
which bypasses this issue entirely. I'm unclear what the actual solution would be going forward regarding UWSM's config options, though, because I don't think the `waylandCompositors` option works anymore.
