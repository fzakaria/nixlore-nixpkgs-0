From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider-chat: ImportError: cannot import name '_imaging' from 'PIL'
Date: Sun, 28 Sep 2025 01:36:38 +0000
Message-ID: <437839.c3342175774@nixpkgs.nixlore.dev>
In-Reply-To: <437839@nixpkgs.nixlore.dev>
References: <437839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437839#issuecomment-3342175774
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just linters or tests, that was simply an example. It can be anything. Tool use is literally anything the AI wants to run to get to to the stated goal. This is why it's important to be that the the aider subprocess call shares the parent environment.

> So say i want aider to run ruff, and ty on a project then i add those deps to my local aider so that its always able to use those tools.

That won't work because of disjoint python and library versions. Aider for example only works with python 3.9 - 3.12, it also doesn't work if you have conflicting versions of the same libs. Which is actually what triggered this bug report. 

Beside if that would work or not, I don't think overriding aider to a custom derivation in every single development shell someone has is sane ergonomics.
