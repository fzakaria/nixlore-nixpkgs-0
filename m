From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Tue, 19 May 2026 03:37:31 +0000
Message-ID: <521373.c4484181159@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#issuecomment-4484181159
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `setuptools` updated beyond 82.0, which removes `pkg_resources`

How do we deal with that for packages which need `setuptools` in their `dependencies` because they import `pkg_resources`?
Right now the only option would be
```nix
meta.broken = lib.versions.versionAtLeast setuptools.version "82";
```
