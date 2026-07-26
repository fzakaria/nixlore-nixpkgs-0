From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bintools-wrapper changes cause massive build time regressions
Date: Sun, 26 Jul 2026 14:32:14 +0000
Message-ID: <545973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545973
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/472652 changed how bintools-wrapper inspects paths. this creates a **MASSIVE** compile time regression, in the case of lix we're looking at over a minute of *configure* time in devshells due to huge amounts of unnecessary subprocess executions. there has to be a smarter way to do this that doesn't impose a 10x penalty on users

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545973
