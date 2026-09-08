From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmd: init at 2.8.3
Date: Tue, 08 Sep 2026 05:15:00 +0000
Message-ID: <499526.c5579647168@nixpkgs.nixlore.dev>
In-Reply-To: <499526@nixpkgs.nixlore.dev>
References: <499526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499526#issuecomment-5579647168
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review! What I did:

- Moved pin data and the node_modules derivation into passthru, referenced through finalAttrs.passthru.
- Replaced manual $HOME creation with writableTmpDirAsHomeHook.
- Added standard phase hooks to the dependency build/install phases.
- Replaced makeBinaryWrapper with makeWrapper.
- Moved the CLI smoke test into installCheckPhase.
- Derived meta.platforms from the pinned platform hashes.
- Removed the obsolete x86_64-darwin hash.
