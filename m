From: "monr3d" <monr3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/misc/soft-serve: service does not have permissions to execute hooks
Date: Sun, 09 Aug 2026 13:13:02 +0000
Message-ID: <498748.c5231699390@nixpkgs.nixlore.dev>
In-Reply-To: <498748@nixpkgs.nixlore.dev>
References: <498748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498748#issuecomment-5231699390
X-GitHub-Login: monr3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure it is needed, that option is already "soft-serve" without any interpolation and using the proposed fix just works because the folder is symlinked.
> 
> ```
> ❯ ls -l /var/lib | grep soft
> lrwxrwxrwx 1 root     root     18 Aug  9 12:38 soft-serve -> private/soft-serve
> ```

It Is symlinked due to the use of `DynamicUser`/`PrivateUser` (I always forget which one). `stateDirectoy` ensure the directories listed exist (or create them if they don't) and since the problem is the missing `/ropos`, adding to the option fix the issue.
If we don't change the module in `nixpkgs`, anyone installing it for the first time will encounter this issue.

I completely forgot about this issue and I will try to make PR next week, but if anyone what to do it instead, I don't mind.
