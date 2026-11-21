From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.json-tricks: fix pandas 3 compatibility
Date: Sat, 21 Nov 2026 22:59:21 +0000
Message-ID: <591468.c7070564713@nixpkgs.nixlore.dev>
In-Reply-To: <591468@nixpkgs.nixlore.dev>
References: <591468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591468#issuecomment-7070564713
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream issue has now been opened: mverleg/pyjson_tricks#116.

The cause is that pandas 3 now gives text columns the `str` dtype. When reading the data back, however, json-tricks converts this dtype to `object` via `numpy.dtype()`.

So only the dtype of the columns is affected, not their contents. Since the values are preserved correctly, I think it is reasonable to disable the test via `disabledTests` for now.

As soon as upstream releases a fix, we can pick it up through a version update or a corresponding patch and re-enable the test.

Alternatively, I can also include the patch that uses `pandas_dtype` directly in this PR, if you prefer that.

---

This comment was written by me in German and machine-translated.
