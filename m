From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/command-not-found: crashes with missing programs.sqlite on flake-based setups
Date: Thu, 17 Sep 2026 17:21:11 +0000
Message-ID: <564286.c5718485102@nixpkgs.nixlore.dev>
In-Reply-To: <564286@nixpkgs.nixlore.dev>
References: <564286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564286#issuecomment-5718485102
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some recent nixpkgs change made it so that dbPath is accessed/checked at eval time, it wasn't being checked before, and because programs.sqlite doesn't exist in flake nixpkgs, it fails with this unreadable mess now. So yeah better add an assertion in command-not-found module if it's enabled, that checks if path exists and produces a readable error clearly pointing at command-not-found.
