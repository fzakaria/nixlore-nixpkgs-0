From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert: openssl: use --cross-compile-prefix to skip strerror tests
Date: Wed, 19 Nov 2025 19:05:55 +0000
Message-ID: <463254.c3554221520@nixpkgs.nixlore.dev>
In-Reply-To: <463254@nixpkgs.nixlore.dev>
References: <463254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463254#issuecomment-3554221520
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Would removeReferencesTo not help here?
 
That would work yeah. It feels more complicated than disabling the test though, but it might be more future-proof.

It needs more complex logic on when `removeReferencesTo` is added to `nativeBuildInputs` and when it runs in `postInstall`. Ideally I wouldn't want to this to have to go through staging to fix it.

> Is it some build metadata that serves informational need?

Yeah the build metadata is embedded into the library.
