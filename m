From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.vxi11: drop
Date: Fri, 28 Nov 2025 13:13:20 +0000
Message-ID: <465682.c3589305037@nixpkgs.nixlore.dev>
In-Reply-To: <465682@nixpkgs.nixlore.dev>
References: <465682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465682#issuecomment-3589305037
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Python312 version is passing on hydra: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python312Packages.vxi11.x86_64-linux

They seem to rely on xdrlib, a standard library module that was deprecated since Python 3.11 and removed in 3.13: https://docs.python.org/3.14/library/xdrlib.html. Upstream looks very quiet unfortunately, so I doubt they are going to migrate to something else.

We could also disable this package for Python ≥3.13, but I'm not sure that's worth it given that we now stopped recursing into `python312Packages`: https://github.com/NixOS/nixpkgs/pull/462746. Maybe drop on `master` and disable for Python ≥3.13 on `release-25.11`? Your call.
