From: "notatallshaw" <notatallshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3.pkgs.pythonRuntimeDepsCheckHook: use per-call prerelease policy
Date: Mon, 19 Oct 2026 20:00:03 +0000
Message-ID: <576094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576094
X-GitHub-Login: notatallshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I plan to deprecate mutability of `packaging`'s core objects to improve performance and hashability. This PR removes specifier mutation from the Python runtime dependency hook ahead of that change.

A new `__replace__` API will cover callers that need a modified copy in future versions of packaging. But we don't need that here, we can pass `prereleases=True` to `contains()` for the installed version, keeping its existing prerelease policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576094
base-commit: cce021503c8ad1a16ed51612bc7e13349b40756a
