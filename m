From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logseq: 0.10.12 -> 0.10.14
Date: Tue, 14 Oct 2025 18:55:55 +0000
Message-ID: <451585.c3403187019@nixpkgs.nixlore.dev>
In-Reply-To: <451585@nixpkgs.nixlore.dev>
References: <451585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451585#issuecomment-3403187019
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so the relevant error is
```
logseq> npm error In file included from ../src/electron-deeplink.mm:1:
logseq> npm error /nix/build/nix-16699-2790092290/source/static/node_modules/node-addon-api/napi.h:843:39: error: in-class initializer for static data member is not a constant expression
logseq> npm error   843 |     static const napi_typedarray_type unknown_array_type = static_cast<napi_typedarray_type>(-1);
logseq> npm error       |                                       ^                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
and it looks like the same thing as https://github.com/nixos/nixpkgs/issues/449891.

So it probably used to work on darwin but got broken by clang update, not logseq update
