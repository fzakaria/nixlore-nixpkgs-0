From: "iljod" <iljod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: fix broken gemdir that caused build failure
Date: Tue, 30 Sep 2025 15:38:45 +0000
Message-ID: <447420.c3352791099@nixpkgs.nixlore.dev>
In-Reply-To: <447420@nixpkgs.nixlore.dev>
References: <447420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447420#issuecomment-3352791099
X-GitHub-Login: iljod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> apologies, i'm currently too exhausted to review the code (not am i experienced in Ruby in any way). but what i've seen looks good

Alright no problem, thanks a lot for looking into it anyways!
If you want an explanation(not saying you want!)
To simply explain what is happening
The build was failing with assertion '((gemFiles).gemdir != null)' failed because the Vagrant package uses bundlerEnv with a path-based gem source (type = "path"), which sets bundledByPath = true internally. This requires gemdir to be defined, but it was missing.
so what this PR does is it added gemdir = src; to the bundlerEnv call.
And now it succesfully builds a previously broken vagrant package

And also the hash was updated so we changed that

And as you can see from the PR bot(and what I'm saying) it successfully builds a working vagrant
