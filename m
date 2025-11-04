From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildComposerProject2: all FODs broken
Date: Tue, 04 Nov 2025 11:04:17 +0000
Message-ID: <451395.c3485355749@nixpkgs.nixlore.dev>
In-Reply-To: <451395@nixpkgs.nixlore.dev>
References: <451395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451395#issuecomment-3485355749
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I discussed with @drupol  about this and he also reached out to upstream[1] for ways to detect this easier (e.g. by tagging a major release when we run into this case). While unfortunate for us, I fully understand that they don't seem themselves doing this.

Now, the question is whether we go forward with this and improve our tooling to

* detect when `vendor/composer` changes
* update FODs automatically
* run diffs to ensure no unrelated changes come in

or whether to continue maintaing something like the v1 builder.

I think the main problem is that we need somebody to do this. I don't see anybody in the PHP team having the capacity (myself included), so the first thing is to find somebody who's willing to step up, implement this and also willing to maintain it when we roll whatever solution we end up with out into nixpkgs.

[1] https://github.com/composer/composer/pull/12524#issuecomment-3452214794
