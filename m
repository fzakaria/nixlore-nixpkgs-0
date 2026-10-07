From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goimapnotify: 2.5.7 -> 2.6.0
Date: Wed, 07 Oct 2026 10:31:23 +0000
Message-ID: <554135.r5441005977@nixpkgs.nixlore.dev>
In-Reply-To: <554135@nixpkgs.nixlore.dev>
References: <554135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554135#pullrequestreview-5441005977
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux (NixOS unstable), applied on top of current master.

- Builds fine. `vendorHash = null` is right: 2.5.8 ships a `vendor/` directory.
- Ran it against a Gmail account watching `INBOX`, side by side with 2.5.7: the startup sync, `onNewMail` and `onDeletedMail` commands fire the same way in both, and it stops cleanly on SIGTERM.

Not regressions, both already happen with 2.5.7: `-version` prints an empty line (the build does not set the version ldflags) and `-list` prints the mailboxes but never exits.

Disclosure: the tests were scripted and run with Claude Code (claude-opus-5-5), which also drafted this comment; I reviewed the results.

Reviewed-by: jontxux <jontxux@users.noreply.github.com>
