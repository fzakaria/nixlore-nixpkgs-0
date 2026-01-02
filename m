From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: add gitHttpBackend options
Date: Fri, 02 Jan 2026 14:45:18 +0000
Message-ID: <475112.r3623278128@nixpkgs.nixlore.dev>
In-Reply-To: <475112@nixpkgs.nixlore.dev>
References: <475112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475112#pullrequestreview-3623278128
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> enable `checkExportOkFiles` and set `strict-export = "git-daemon-export-ok"` in `settings`.

Would an assertion or warning for this invariant make sense?

An eval warning might also be another option for a backport? Though, I guess even changing the default could be okay if this is considered a security fix, which it is IMO (not a cgit user myself).

What do you think about testing both variants in the VM test and adding a check that ensures that private repos are actually private when checkExportOkFiles is set?
