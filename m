From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Sat, 16 May 2026 13:54:30 +0000
Message-ID: <512256.c4467051749@nixpkgs.nixlore.dev>
In-Reply-To: <512256@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#issuecomment-4467051749
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consider the error message to be an integral part of the module system. We should make sure that we don't accidentally degrade them when making changes.

For most of those assertions the threshold of what they should do is just identify that our custom error message is hit, and not something else, like an obscure type error or whatnot.

I'd do `git checkout lib/tests/modules.sh`, then, iiuc:
```sh
checkConfigError 'The option is declared in .options. (as options\.wrong1)' config.wrong1 ./error-mkOption-in-config.nix
```

The string between `'` quotes is a regex, so you _could_ match arbitrary option names, but we may as well be specific and make sure that it keeps working correctly.
Substitution could be done with `"` quotes instead of `'` quotes, but I don't think we need that. It's just two assertions, so there's no need to generalize their logic.
