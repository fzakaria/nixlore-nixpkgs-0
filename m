From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo-rs: add pam.services.su-l for su -l
Date: Sun, 24 Aug 2025 17:36:33 +0000
Message-ID: <431219.c3218258424@nixpkgs.nixlore.dev>
In-Reply-To: <431219@nixpkgs.nixlore.dev>
References: <431219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431219#issuecomment-3218258424
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain this change in more detail? I don't quite understand it.

My goal is to fix being able to run `su -l`, specifically in the context of entering an Incus instances.
```
𑁱 incus shell worker1
su: Authentication failed, try again.
su: Authentication failed, try again.
su: Maximum 3 incorrect authentication attempts

𑁱 incus alias list
+-------+----------------------+
| ALIAS |        TARGET        |
+-------+----------------------+
| shell | exec @ARGS@ -- su -l |
+-------+----------------------+
```
Which generates this error, indicating it's attempting to use the `su-l` service. This service isn't necessary for sudo, but apparently is for sudo-rs.
```
Aug 24 13:31:50 worker1 su[313036]: pam_warn(su-l:auth): function=[pam_sm_authenticate] flags=0x8001 service=[su-l] terminal=[/dev/pts/6] user=[root] ruser=[root] rhost=[<unknown>]
```
> Looks good in principle, but I'm wondering why you set different default settings than what we have for the other sudo-rs pam services? Is there any reference for this?

I opted for these settings as they are the `su` settings in [shadow.nix](https://github.com/NixOS/nixpkgs/blob/128ab1d92d64558d64074bc8e225ee85d9c5bac6/nixos/modules/programs/shadow.nix#L228-L232).
