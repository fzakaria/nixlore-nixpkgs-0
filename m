From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgmatic: improve checks
Date: Wed, 04 Nov 2026 02:38:24 +0000
Message-ID: <565397.c6621040316@nixpkgs.nixlore.dev>
In-Reply-To: <565397@nixpkgs.nixlore.dev>
References: <565397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565397#issuecomment-6621040316
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some additional changes:
- borgmatic is now passed via `nativeBuildInputs` to play nice with cross-compilation
- the stdout of borgmatic is redirected to `/dev/null` to ignore the output produced when the config file contains no errors (if this is not the case the output is produced via stderr)

I ran the tests (both with a valid and invalid configuration) to ensure the expected behavior.
