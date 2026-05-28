From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Thu, 28 May 2026 06:00:34 +0000
Message-ID: <519448.c4561226103@nixpkgs.nixlore.dev>
In-Reply-To: <519448@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#issuecomment-4561226103
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is still really difficult to review. Not adding a new test in the same commit as porting the old ones might help

Sorry about that, I'll split it further.

> but even without all the polkit stuff I still have to wonder if this is really worth the explosion in length...

The primary reason behind this migration of test logic from `testScript` to a dedicated python script that is auto-started is this:
1. The COSMIC DE session is different than the backdoor from `testScript`, forcing us to be creative in launching apps for our test.
2. This worked up until we needed to add polkit testing, where we really need to either recreate the COSMIC DE session or launch it inside the session.
3. I would be happy to keep polkit in `testScript` but I intend to add more tests in future (logout, re-login, lock, unlock, notifications, etc) and that complexity isn't worth it in `testScript` IMHO.

So yes, it isn't worth it _right now_ given we haven't changed much, but I'd rather refactor now than later. The test for polkit was added as a matter of urgency since it is very much a core component that every user expects to work properly.

> I haven't tried, so maybe it doesn't make sense, but would it be possible to avoid the long timeout by running a separate instance of a Python program for each application we want to test?

Do you mean some sort of multi-threading/parallelism with like a thread per app? We can't do this without also increasing our `virtualisation.memorySize` from 4GiB to something un-OOM-able.
