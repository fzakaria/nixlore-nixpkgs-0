From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildComposerProject2: nondeterministic output when doing github fallback
Date: Wed, 31 Dec 2025 19:00:45 +0000
Message-ID: <475465.c3702723014@nixpkgs.nixlore.dev>
In-Reply-To: <475465@nixpkgs.nixlore.dev>
References: <475465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475465#issuecomment-3702723014
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think github ends up changing the downloaded source based on things like .git or .gitattributes, thus changing the hash. A clean way around this isn't immediately obvious to me. But the current behavior is confusing because it will lead to weird failures where you think you've got a mismatched hash but you actually don't. There's two possibilities I can think of:

- We can drop `git` from the path when running composer, so it errors out? That seems like a better outcome than "succeeding" but having a mismatched hash.
- We could make git the default instead of dist. Then, we could pull curl from the path beforehand to ensure consistency
