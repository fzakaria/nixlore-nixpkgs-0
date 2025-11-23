From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify our stance on `nixpkgs-review`
Date: Sun, 23 Nov 2025 11:43:16 +0000
Message-ID: <426408.c3567862876@nixpkgs.nixlore.dev>
In-Reply-To: <426408@nixpkgs.nixlore.dev>
References: <426408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426408#issuecomment-3567862876
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why that's still being said. It's just wrong, imho. nixpkgs-review defaults to taking eval results from GitHub Actions and doesn't need much memory for that. Am I missing anything?

`nix run nixpkgs-review pr` just OOMed my system after exhausting 16 GB of RAM and a 24 GB swapfile and I couldn't believe the issue template would recommend running a tool that behaves like this.

I think the issue is that I don't have `gh` installed (presumably like many people who run nixpkgs-review via `nix run`?), because the tool prints this message saying local evaluation is used:
```
No GitHub token provided via GITHUB_TOKEN variable.
Falling back to local evaluation.
Tip: Install the `gh` command line tool and run `gh auth login` to authenticate.
```

**Crucially there is no indication that this would enable dramatically lower RAM use.**

Perhaps it would be more reasonable to abort at this point and only use local evaluation when explicitly requested with some new `--allow-local-eval` switch?
