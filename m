From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: unbreak packages on darwin (1/8)
Date: Tue, 01 Dec 2026 11:17:18 +0000
Message-ID: <596021.c7309432357@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021#issuecomment-7309432357
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `zim`, `simpful` and `matplotlib-venn` fail because they start macOS GUI code (AppKit) during the build or tests, which aborts in the sandbox (`required built-in appearance SystemAppearance not found`).
> 
> pyhanko fails for a different reason: oscrypto reads the macOS system trust store through the Security framework, which the sandbox blocks.
> 
> The diff below fixes it, plus `pyhanko-cli` (same cause) and `maigret` (needs local networking for its tests), whose failures only showed up once pyhanko built. Tested on aarch64-darwin.
> Darwin fixes for pyhanko, pyhanko-cli and maigret (tested on aarch64-darwin)

Thank you!
My nix-darwin is sandbox = false, which makes the remote review failure.
I have updated code, and verified locally, also updated PR desc.

BTW, `pyhanko, maigret` was moved out of this PR scope for now.
