From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: substitute pname for strings (pkgs/development/)
Date: Tue, 21 Apr 2026 00:20:59 +0000
Message-ID: <511828.c4285094574@nixpkgs.nixlore.dev>
In-Reply-To: <511828@nixpkgs.nixlore.dev>
References: <511828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511828#issuecomment-4285094574
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is me essentially favoring the side against using pname where it would break if overridden. I am not of the impression that there is a equal balance in favor and not. Most cases where I see (mainly non-committer) reviewers asking for use of `${pname}` is based on pattern recognition.

There are valid patterns, like `name = "${pname}-${version}"`, that make sense. I do not migrate those. These cases includes things like naming `cargoDeps` derivations or `runCommand` tests in `passthru.tests`, i.e. patterns that are copy-paste-able between derivations and that should be affected if `pname` is overridden. (I read non-`finalAttrs` derivations as if they are `finalAttrs`, because anyone may opt to do that migration as well.)
