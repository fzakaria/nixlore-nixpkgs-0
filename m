From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.trivial: add boolToBit
Date: Sun, 21 Sep 2025 09:39:35 +0000
Message-ID: <443913.c3315879277@nixpkgs.nixlore.dev>
In-Reply-To: <443913@nixpkgs.nixlore.dev>
References: <443913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443913#issuecomment-3315879277
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Very much against in this current form, because in bash 0 means success while 1 means failure. If we want this, the name of the function has to be unambiguous.
> 
> What do you think about renaming it to `boolToBinary`?

boolToBinary: still conveys 0/1, but might suggest string binary representation ("0"/"1") or even base-2 encoding.

I would suggest `boolToBit` to avoid confusion with shell. Should also be explicitly made clear in the doc-comment.

`uses the integers 1 and 0 to represent boolean values` is definitely ambiguous.

You should also add an example to make it extra clear. 

Seems there are ~1.4k possible [usages](https://github.com/search?q=%22then+1+else+0%22+lang%3Anix&type=code) but i am still unsure if using this function would help in ergonomics or maintaining the code (i.e. by improving readability)
