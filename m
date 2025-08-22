From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Fri, 22 Aug 2025 22:03:44 +0000
Message-ID: <432251.c3215798215@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3215798215
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, i'll have to think about how to track this down tomorrow after some sleep. You do have a workaround, but i would really like to get this fixed for good, so cooperation in running tests is appreciated.
Likely the next best step would be creating an `audit` rule to try and see which process is setting up `/var/run` if gdm starts after it already complains.

E.g. (might need refinement):
```nix
security.audit = {
  enable = true;
  rules = [
    "-a always,exit -F path=/var/run -F arch=b64 -S mkdir -S mkdirat -k var-run-watch"
  ];
};
```
You should be able to `nixos-rebuild boot` just fine even if you can't `nixos-rebuild switch`.

Then do a boot (with removed `/var/run` so whatever creates it creates it anew), then get logs using `sudo ausearch -k var-run-watch` (replace sudo with whatever elevator you like using). The important part here is to find the syscall that creates the directory, and then look at the `exe` field to see what creates it.

Admittedly, this might be a bit overkill, but it *should* log the binary that is doing that `mkdir` call.
You can omit `-F arch=b64 -S mkdir` to get all syscalls on that path, but i fear the log would get astronomically large, so i wrote this with syscall filtering.

Explanation to what this does:
`audit` allows logging syscalls from the kernel. The kernel has a buffer of audit messages it keeps, so even if the audit userspace daemon starts after the offending service putting `/var/run` in place, the kernel will have caught it and it will still be logged. We match `always` (the rule is active), on the path (`/var/run`), on 64-bit syscalls, the `mkdir`/`mkdirat` syscalls, and finally log that with a "key" so we can later query the logs for that key (just makes search easier if you have other audit rules on your system).

Sorry, i am out of good simple ideas, so its time to get systematic. Audit is about the biggest gun i have at my disposal for hunting this.
