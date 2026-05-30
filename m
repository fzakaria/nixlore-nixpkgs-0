From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: disable maintenance mode via environment variables
Date: Sat, 30 May 2026 02:56:52 +0000
Message-ID: <525255.c4581414607@nixpkgs.nixlore.dev>
In-Reply-To: <525255@nixpkgs.nixlore.dev>
References: <525255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525255#issuecomment-4581414607
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm slightly surprised I didn't hit this problem when I made this fix, as the test repo I was using absolutely had submodules!

I've noticed this inconsistency too. In #524670, we're trying to bump the version for packages of the COSMIC DE and only one package (`cosmic-idle`) of 25+ that depends on the `libcosmic` crate has failed in this manner. The rest of the packages did not seem to have this issue. I'm honestly not sure what to make of that.

> Without yet having looked at the code, a possible alternative to GIT_CONFIG_* environment variables -- not that I don't love some good Bash insanity -- is to use a global Git config file created in a temporary directory, and if there's a config file provided (which is the reason I didn't go with this option originally), reference that file by calling git config --global include.path <file>.

I don't have a strong opinion on this. I'm happy to refactor this PR if that's what you want.
