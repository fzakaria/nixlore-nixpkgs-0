From: "paveg" <paveg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aqua: init at 2.62.2
Date: Fri, 31 Jul 2026 01:22:22 +0000
Message-ID: <546548.c5138092481@nixpkgs.nixlore.dev>
In-Reply-To: <546548@nixpkgs.nixlore.dev>
References: <546548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546548#issuecomment-5138092481
X-GitHub-Login: paveg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ap-1 

Thanks for the review! Applied all suggestions:
- Updated to 2.62.2
- Dropped the custom `postCheck` — the default check phase scoped to `cmd/aqua` by `subPackages` avoids the network-dependent test entirely, and keeps `-vet=off` (the vet breakage was indeed unintentional)
- Removed the redundant `versionCheckProgram`
- Switched `platforms` to `lib.platforms.unix`

Rebuilt and verified on aarch64-darwin (version check + shell completions).
