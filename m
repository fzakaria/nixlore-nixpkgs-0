From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {clang,gcc}_multi: remove manual throws
Date: Sun, 20 Jul 2025 12:33:45 +0000
Message-ID: <426902.c3094492449@nixpkgs.nixlore.dev>
In-Reply-To: <426902@nixpkgs.nixlore.dev>
References: <426902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426902#issuecomment-3094492449
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, one downside of returning `null` is, that this will be used as buildInput in dependencies. Thus, packages which make use of `clang_multi` or `gcc_multi` now start appearing on other platforms - even though they won't build there (I guess).

(drafted until https://github.com/NixOS/nixpkgs/pull/426645 is done)
