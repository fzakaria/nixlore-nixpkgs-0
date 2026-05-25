From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2-minimal: fix aarch64-linux build
Date: Mon, 25 May 2026 23:04:35 +0000
Message-ID: <523245.c4537845181@nixpkgs.nixlore.dev>
In-Reply-To: <523245@nixpkgs.nixlore.dev>
References: <523245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523245#issuecomment-4537845181
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the PR! This seems reasonable to me, though I do wonder:

```
    # ACL2 8.6 assumes SBCL can enable floating-point traps. On
    # aarch64-linux, SBCL can leave :TRAPS NIL after enabling them, so use
    # ACL2's existing exceptional-float checking path instead. See:
    # https://github.com/acl2-devel/acl2-devel/commit/0632b37adffb6b5fd71d8438d519133281f837ec
```

The wording of this seems to imply that SBCL on aarch64-linux is capable of enabling floating-point traps but just leaves `:TRAPS NIL` in `(sb-int:get-floating-point-modes)`, for some reason. Is that the case? Or is SBCL actually incapable of enabling floating-point traps on aarch64-linux? If the latter then the patch is necessary to preserve soundness I suppose. If the former, the patch is still prudent but a bug should also be opened against SBCL, I would think.

Also,

> Upstreaming this seems nontrivial, since the [ACL2 contributing docs](https://www.acl2.org/doc/index.html?topic=ACL2____HOW-TO-CONTRIBUTE) say this:
>
>> While the community is invited to submit contributions to the [Community Books](https://www.acl2.org/doc/index.html?topic=ACL2____COMMUNITY-BOOKS), source files outside of the books/ directory should not be modified, except by system maintainers.
>>
>>Suggestions for system changes can be emailed to [Matt Kaufmann](mailto:kaufmann@cs.utexas.edu). (Prospective system developers should see the [developers-guide](https://www.acl2.org/doc/index.html?topic=ACL2____DEVELOPERS-GUIDE).)

I guess it depends on one's definition of nontrivial. In the past Matt has been quite open to suggested changes if they're submitted to him with a thorough explanation of one's motivation and justification for the change. Note that the code for these checks appears to have changed a bit since ACL2 8.6.
