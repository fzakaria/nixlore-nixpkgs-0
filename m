From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Sat, 05 Dec 2026 20:44:43 +0000
Message-ID: <596128.c7445073498@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7445073498
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posting this here because it's the thread with the most participants with regards to the topic.

I think we should backport this to 26.11. Waiting until 27.05 doesn't seem appropriate. And I currently think we should do so rather soon so that it's at least, for those who haven't yet done their stable upgrade, less disruptive.

What i'm currently unsure about is the `age-plugin-tpm` package. I would prefer not to break it like on master.
The "best" i could currently come up with (and i hate it) is https://github.com/NixOS/nixpkgs/compare/release-26.11...herbetom:nixpkgs:release-26.11_age-plugin-tpm_age_1_3

So rename it, add a throw for the old name and have users deal with it. That way at least only users of that package are inconvenienced ...

Maybe there are better ideas?

---

If we indeed follow through on the backport we should also take the following PRs:
- #597928
- #597922
- #597918
- #597950
