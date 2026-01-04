From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-user-dirs-gtk: 0.14 -> 0.16
Date: Sun, 04 Jan 2026 21:51:52 +0000
Message-ID: <476719.c3708457585@nixpkgs.nixlore.dev>
In-Reply-To: <476719@nixpkgs.nixlore.dev>
References: <476719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476719#issuecomment-3708457585
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #476704 merged, we can either: 
1. wait for the next staging-next iteration (in a few weeks) and then merge this
2. merge this to staging
3. merge this to master

If 3 is what we end up going with, the systemd service dependency is only a problem if the package is added under `systemd.packages`, which is not happening right now. Further, if the package is added to `systemd.packages`,  it will silently fail and do nothing, which isn't really a problem considering that `xdg-user-dirs{,-gtk}` are not being automatically run at the moment.

With that said, either option is okay for me. I'd probably prefer 2.
