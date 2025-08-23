From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 07:20:37 +0000
Message-ID: <432251.c3216524604@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216524604
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, you probably needed `security.auditd.enable = true;` for `ausearch` to work correctly, but oh well, the journal logs of audit are still helpful to some degree.

This does say `systemd-tmpfiles` is the first thing touching that path... Now i am thoroughly confused. Might there be a package adding rogue tmpfile rules, tricking `systemd-tmpfiles` itself to put that directory? Maybe grep through `/etc/tmpfiles.d` to see which rule files try to touch `/var/run`?

This is getting weirder by the second, and i am quickly racing towards the end of my knowledge and ideas...
