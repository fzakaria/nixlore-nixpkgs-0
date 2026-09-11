From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-09-05
Date: Fri, 11 Sep 2026 05:04:31 +0000
Message-ID: <560469.c5629750959@nixpkgs.nixlore.dev>
In-Reply-To: <560469@nixpkgs.nixlore.dev>
References: <560469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560469#issuecomment-5629750959
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> *   `ceph` https://hydra.nixos.org/build/345054881
>     It's a persistent annoyance due to using python 3.12 packages
>     Maintainers: […]

Not a staging regression, and not specific to Python 3.12 technically.
The upstream Python package which is currently broken simply chose to only run their doc tests (which are the ones that fail) against a single version only, and that happens to be 3.12.
If upstream decided to bump their minimum Python version then we'd see failures in the newer versions too.
That said, the issue is present on *nixos-unstable* (and thus *master*), and is fixed by #560020.
See also: #560576 https://github.com/NixOS/nixpkgs/issues/560235#issuecomment-5560205413
