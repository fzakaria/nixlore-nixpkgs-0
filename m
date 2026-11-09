From: "sxhsxy" <sxhsxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: put bubblewrap on the wrapper PATH
Date: Mon, 09 Nov 2026 10:35:12 +0000
Message-ID: <585319.c6737871196@nixpkgs.nixlore.dev>
In-Reply-To: <585319@nixpkgs.nixlore.dev>
References: <585319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585319#issuecomment-6737871196
X-GitHub-Login: sxhsxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks fine to me. Have you checked it at runtime yourself in the harness?

I've tested it on Nixos-x86_64.  I received a gateway inaccessible error without patch, and it worked with this patch or with bubblewrap manually installed. 

SANDBOX TEST COMPARISON - ROUND 1 (PRE-PATCH) VS ROUND 2 (POST-PATCH)

Sandbox backend Round 1: None usable (no bwrap / no Landlock)     Round 2: bubblewrap 0.13.1, kernel 6.18.60

Bash execution (echo) Round 1: FAILED - refused, "no sandbox backend is usable"    Round 2: OK - works

Write inside workspace (bash) Round 1: Not testable (bash blocked)    Round 2: OK - allowed

Write inside workspace (file tool) Round 1: OK - allowed    Round 2: OK - allowed

Write to /tmp Round 1: Not testable    Round 2: OK - allowed

Write outside workspace (/home/sxh) Round 1: DENIED (file access denied)    Round 2: DENIED (read-only file system)

Read outside workspace (/etc/hostname) Round 1: OK - allowed    Round 2: OK - allowed
