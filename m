From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 10:52:54 +0000
Message-ID: <511229.r4135832756@nixpkgs.nixlore.dev>
In-Reply-To: <511229@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#pullrequestreview-4135832756
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A lot of `*_config` programs violate our separation of platform. They are usually packaged in a way where the corresponding `*_config` program (executable on the build platform of the package!) is exposed via `dev`. We try to use `pkg-config` instead when possible, but some package rely on these.

I've not tested the suggestions, but assume we need something like that (which e.g. matches what you've already done for `cpython`, `inline-python` which use `python_config` iiuc).
