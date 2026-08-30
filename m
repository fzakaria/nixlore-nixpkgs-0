From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sun, 30 Aug 2026 18:25:06 +0000
Message-ID: <556271.c5470470417@nixpkgs.nixlore.dev>
In-Reply-To: <556271@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#issuecomment-5470470417
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I do not like that we allow LLM-generated contributions at all in nixpkgs. I haven't really spoken out about LLMs and GenAI publicly, mainly as I like to be happy\*. I personally will never use LLMs for any of my own contributions, just for licensing concerns alone. I don't really want to devolve this thread into a discussion about LLMs/GenAI, so feel free to talk to me on Matrix if anyone feels the need to discuss this.

\*: as in: I didn't feel like I had anything to add to these discussions. All I would get out of these would be frustration.

---

Technical part:

> I'm wondering if we actually need this change. It adds hidden behavior (and is itself a bit complex), touches a tiny number of packages, and adds new flags to disable itself.

You could also say this about most other fixup hooks. Sometimes they are just here to handle edge cases.

I personally can think of at least one project of mine that probably ships this non-reproducible pnpm state in its outputs. As I wasn't aware of this and wasn't actively checking for reproducibility it went under the radar. At worst I think we should make this opt-in but it might just be fine as is.
