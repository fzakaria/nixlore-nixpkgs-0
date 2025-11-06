From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.extendMkDerivation: add argument excludeFunctionArgNames and improve argument documentation
Date: Thu, 06 Nov 2025 13:24:43 +0000
Message-ID: <459124.c3497255675@nixpkgs.nixlore.dev>
In-Reply-To: <459124@nixpkgs.nixlore.dev>
References: <459124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459124#issuecomment-3497255675
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In most cases, we should be able to remove the deprecated arg from the destructured args and instead use `{ ... }@args: together with args ? deprecated or args.deprecated or \"default\"`.

Trivial build helpers, fetchers, and special build helpers typically avoid ellipses. The deprecated argument still needs to be present in the set pattern before hard removal.

Without dedicated `functionArgs` filtering on the `lib.extendMkDerivation` side, one would need to decorate `extendDrvArgs` manually, which changes the indentation and creates unnecessarily large diff.
