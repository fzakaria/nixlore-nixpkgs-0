From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/run0: persistentAuth does not seem to work
Date: Fri, 27 Nov 2026 20:57:40 +0000
Message-ID: <594271.c7228000645@nixpkgs.nixlore.dev>
In-Reply-To: <594271@nixpkgs.nixlore.dev>
References: <594271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594271#issuecomment-7228000645
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! I was able to find problem.

For some reason, mullvad of all things seems to break it?

when running `cat /proc/$$/cgroup` in my terminal I get this output with mullvad enabled:

```
1:net_cls:/
0::/user.slice/user-1000.slice/user@1000.service/app.slice/beer.service
```

when disabling mullvad, and rebooting after, I now get this output:


```
0::/user.slice/user-1000.slice/user@1000.service/app.slice/beer.service
```

and after this, `run0 true; sleep 0.1; run0 true` now works and only requests the password once.

This is a super weird bug and I'm not even sure where this should be reported to lol
