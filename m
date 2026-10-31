From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: croc: Overwrite-confirmation bypass via a crafted "croc-stdin-" filename on receive
Date: Sat, 31 Oct 2026 14:56:30 +0000
Message-ID: <581354.c6545024309@nixpkgs.nixlore.dev>
In-Reply-To: <581354@nixpkgs.nixlore.dev>
References: <581354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581354#issuecomment-6545024309
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, someone might be wondering why a vendored patch rather than something else:

- `release-26.05` is on 10.4.3 and no 10.x release has the fix (10.7.0 still has the same prompt exemption). Upstream's fix is on the v11 line only, and it doesn't apply to the 10.x tree. Cherry-picking #562700 isn't an option for the same reason.
- FMPOV bumping stable to 11.x would be a major jump for a medium-severity (CVSS 4.2) issue.
- A minimal patch keeps stable on 10.4.3 and changes only the vulnerable receive path.

What else was possible:
- Bump to 11.5.5 (same as master).
- Bump to 11.5.2 (the minimum fixed version)- ddiverges from master.
- Bump to 10.7.0. Not a fix...
- Drop only the `croc-stdin-` check. 10.4.3 trusts the sender-supplied `SendingText` flag without validation, so that would leave an equivalent bypass. That's why the patch also validates text offers.
- Do nothing on stable. The severity is low, but the fix is small and the tracker flags stable.

If maintainers prefer a bump to 11.x for stable, I'm happy to switch. Or there might be a better option that I'm not aware of? Anyhow I'm open to constructive feedback on this. 🙏🏻
