From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix permissions on seccomp helper
Date: Sat, 18 Apr 2026 18:02:57 +0000
Message-ID: <510952.c4274274384@nixpkgs.nixlore.dev>
In-Reply-To: <510952@nixpkgs.nixlore.dev>
References: <510952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510952#issuecomment-4274274384
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there other known issues with the sandbox? I am using this branch, but somehow the sandbox auto-approve doesn’t work at all now (claude still asks for permissions).

(Likely upstream of course, so may just disappear once this PR and https://github.com/NixOS/nixpkgs/pull/511117 join forces.)

---

Claude itself says it’s an bug:

```
● Confirmed and clean diagnosis:

  - Session started (sandbox initialized OK — failIfUnavailable didn't trigger)
  - Bare pwd auto-allowed by sandbox ✓
  - FOO=bar pwd requires approval ✗

  Conclusion: this is a Claude Code bug — sandbox auto-allow doesn't strip env-var assignments
   before matching. Worth filing upstream.
```

So nevermind, this PR still helps.
