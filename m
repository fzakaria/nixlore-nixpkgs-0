From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Fri, 28 Aug 2026 01:17:56 +0000
Message-ID: <481112.c5447176210@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#issuecomment-5447176210
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at the many OfBorg failures, and there were a few categories of failure:

* test isn't applicable to that platform: https://github.com/NixOS/nixpkgs/pull/557215 will fix this
* test setup is incorrect for aarch64-linux: https://github.com/NixOS/nixpkgs/pull/557215
* test too slow on OfBorg's aarch64-linux runners, since they runs VM tests via TCG. That wasn't introduced by this PR. WIP on raising that, but I confirmed they pass when running via kvm (which Hydra does).
* OOM when building the `ty` crate (needed by NixOS VM test infra). I didn't look much into that, but I confirmed this passing when running on a larger aarch64-linux machine. https://github.com/astral-sh/ty/issues/2199 looks related.

None of the above blocks this PR, which looks great. Thank you @hustlerone!
