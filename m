From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtest: Fix for or-conf
Date: Tue, 01 Sep 2026 08:24:42 +0000
Message-ID: <558488.c5491118626@nixpkgs.nixlore.dev>
In-Reply-To: <558488@nixpkgs.nixlore.dev>
References: <558488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558488#issuecomment-5491118626
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `or-tools` fails with:

Both failures are pre-existing and unrelated to this PR's gtest/abseil fix:

- ortools: pkg_resources import in check_dependencies.py — the setuptools dropped-pkg_resources bug, already fixed in #551898.
- slothy: just a transitive failure since it depends on ortools directly (dependencies = [ ortools ... ]) — not an independent issue.

So it's kind of a chicken-and-egg problem. How do you want to handle this?
