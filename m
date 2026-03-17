From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules: default to `emptyValue`
Date: Tue, 17 Mar 2026 14:36:58 +0000
Message-ID: <500104.c4075460090@nixpkgs.nixlore.dev>
In-Reply-To: <500104@nixpkgs.nixlore.dev>
References: <500104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500104#issuecomment-4075460090
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whole nix ecosystem

I appreciate your ambition, but in my estimation this is fairly low risk.

The only failure mode I see is doing `tryEval` on an option `value` (i.e. `config.` something), but that's a bit convoluted and not how the module system is used generally.

Furthermore, most submodules where "no modules" is a valid definition of the submodule, those would have been discovered, disabling the old exception throwing "functionality".
