From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Thu, 14 May 2026 19:46:30 +0000
Message-ID: <519655.c4454177101@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#issuecomment-4454177101
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi, good catch! Thanks for testing.

Digging through the bazarr/dynaconf source, it looks like the entire back-end (python) is written for case-insensitive settings, but the front-end (js) implementation is all case-sensitive. So you are right that it is an upstream bug.

That means that the current implementation "works" in the sense that bazarr's runtime behavior is correct (hence why the API tests all pass), but the UI is broken. This doesn't seem like an acceptable outcome to me.

I should be able to fix it by reworking the PR to use `INCLUDES_FOR_DYNACONF` instead of `DYNACONF_*`. As far as I can tell, that code path skips all of dynaconf's uppercase normalization logic. I'll add some more tests to explicitly verify the on-disk `config.yaml` is all lowercase too.
