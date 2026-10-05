From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Mon, 05 Oct 2026 18:51:07 +0000
Message-ID: <540720.c6000963759@nixpkgs.nixlore.dev>
In-Reply-To: <540720@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720#issuecomment-6000963759
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks for reaching out.

> Do we have many instances where `disabled` is overridden in Nixpkgs, or does this only affect out-of-tree users?

A quick search for "disabled = false" and "disabled = true" suggests that no package is overriding them this way. I anticipate that the impact (if any) would be out-of-tree.

In addition, I just noticed that we'll need another layer in `python-packages-base.nix` (like `overrideStdenvCompat` but not so large) that transparently convert `{ disabeld = true; }` from `buildPythonPackage` to `meta.problems.unsupportedPython` and drop the `disabled` argument, just for `<pkg>.overridePythonAttrs` to work consistently (always add/remove `meta.problems.unsupported` instead of touching `disabled`).
