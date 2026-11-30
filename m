From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: add passthru.tests.withCheck derivation for glibc tests
Date: Mon, 30 Nov 2026 09:57:25 +0000
Message-ID: <565558.c7274914139@nixpkgs.nixlore.dev>
In-Reply-To: <565558@nixpkgs.nixlore.dev>
References: <565558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565558#issuecomment-7274914139
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 yes, I agree that getting this to run during the final package build would be valuable, as it has already been shown to be effective in catching issues. Looking at commit history, the package gets updated once or twice a month, so it doesn't seem like too much of an additional burden to run the tests, and we get more confidence in the resulting packaging.
The tests have two additional dependencies (coreutils and libidn2). I'm not 100% aware of all the bootstrap details and steps, but AFAIU coreutils is available, but libidn2 is not. If this is the case, we could add both the easy knob to switch tests off and selectively disable the tests that depend on libidn2 if not available.
