From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3Packages.eventlet: relax greenlet
Date: Wed, 17 Sep 2025 15:42:52 +0000
Message-ID: <443710.r3235123776@nixpkgs.nixlore.dev>
In-Reply-To: <443710@nixpkgs.nixlore.dev>
References: <443710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443710#pullrequestreview-3235123776
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried to build eventlet with official greenlet rather than pypy's builtin. However an error occured.
```
 >     from ._greenlet import _C_API # pylint:disable=no-name-in-module
 >     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 > ModuleNotFoundError: No module named 'greenlet._greenlet'
 For full logs, run:
   nix log /nix/store/gpkck7rvlkjvb4yc32zywhh27j9zjxa9-pypy3.11-eventlet-0.40.0.drv
```
So i would prefer the builtin one. We can't pass all the tests and make sure it's 100% compatible, but what can we do.

Reviewed-by: qbisi <qbisi@users.noreply.github.com>
