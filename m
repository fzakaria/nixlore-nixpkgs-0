From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.matrix: skip ps-based pty tests on darwin
Date: Sun, 22 Nov 2026 10:38:22 +0000
Message-ID: <591285.c7077922119@nixpkgs.nixlore.dev>
In-Reply-To: <591285@nixpkgs.nixlore.dev>
References: <591285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591285#issuecomment-7077922119
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this PR together with the update to matrix 0.3.0 from #590396 on aarch64-darwin.

The change still works with version 0.3.0: the `sed` still finds the tests in question in the new version, and with both PRs all seven affected packages build successfully.

Without this PR, matrix 0.3.0 still fails on Darwin with exactly the same two tests:

* `SIGTSTP stops the job`
* `continued in the background, it stops again`

This confirms that this PR remains necessary for the update to 0.3.0 as well and continues to work as intended.

---

This comment was written by me in German and machine-translated.
