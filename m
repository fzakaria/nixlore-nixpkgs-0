From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: don't require breaking packages that need versioned libraries
Date: Sun, 15 Nov 2026 21:52:30 +0000
Message-ID: <588679.c6901955013@nixpkgs.nixlore.dev>
In-Reply-To: <588679@nixpkgs.nixlore.dev>
References: <588679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588679#issuecomment-6901955013
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Drive-by comment with little subject-area knowledge, but seemingly even a `nixpkgs-review` isn't enough to ensure there's no breakage. This PR of mine was reverted despite all reverse dependencies building: #585157

As I understand it, your PR was reverted because it broke the rules on adding versioned attributes to `dependencies`, not because it directly broke any builds (it didn't as far as I can tell). It's unfortunately a little more complicated than that. The main problem is that one Python interpreter process only ever allows one version of the same dependency (or to be more precise, one instance of the same module name) to be available at the same time. Because of this, for example, with your PR merged, reusing semgrep in nixpkgs (or out of tree) could have easily broken builds in non-obvious and difficult-to-resolve ways. See e.g. my example (and the rather extensive explanation) in https://github.com/NixOS/nixpkgs/pull/588679#discussion_r4580156258.
