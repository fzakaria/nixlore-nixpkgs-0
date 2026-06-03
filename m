From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: support structuredAttrs
Date: Wed, 03 Jun 2026 18:23:07 +0000
Message-ID: <526277.c4615494266@nixpkgs.nixlore.dev>
In-Reply-To: <526277@nixpkgs.nixlore.dev>
References: <526277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526277#issuecomment-4615494266
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a further simplification to the tests: https://github.com/NixOS/nixpkgs/compare/f2cb7c5d4a144bcf9026d5c1ce232a7cedd1b5fa..0c0980f13122c07211ca0c6ad4992a162f62bcab

It turns out `qtWrapperArgs` is processed when the hook is sourced, before the `wrapQtAppsHook` function itself is invoked by any stdenv phase.

Therefore, only the `runtime` integration test needs to call `wrapQtAppsHook`. The `qtWrapperArgs` unit test has been simplified to only exercise the hook's setup logic, which is where `qtWrapperArgs` is setup & processed.
