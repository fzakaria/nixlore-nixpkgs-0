From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Thu, 06 Aug 2026 21:49:57 +0000
Message-ID: <511880.c5209350533@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-5209350533
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rajil I'm running on my own module right now - would try to open a PR during my vacation. Only issue with the 0.16 release right now is the libmalloc, in my local module I've configured it like this suggestion https://github.com/NixOS/nixpkgs/issues/545218#issuecomment-5080322488

It's kinda a question of preference, stalwart configuration through nix depending on how you're approaching it doesn't make a lot of sense for some aspects. But that of course depends on your use-case of course. Setting up an initial admin user through a password-file and then continuing the internal config through stalwart might be feasible. Migration was a bit of work, not sure how to deal with that best in the module.

```nix
systemd.service.stalwart.environment.LD_PRELOAD = "${pkgs.mimalloc}/lib/libmimalloc.so.3";
```

Also: Sorry for no response, I didn't receive GitHub emails since I've rotated email and GitHub requires a config than just setting a new primary email.
