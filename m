From: "yorha-operator" <yorha-operator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mistral-vibe
Date: Thu, 29 Oct 2026 00:24:19 +0000
Message-ID: <567218.c6484349421@nixpkgs.nixlore.dev>
In-Reply-To: <567218@nixpkgs.nixlore.dev>
References: <567218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567218#issuecomment-6484349421
X-GitHub-Login: yorha-operator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed fixed on nixos-unstable: mistral-vibe 3.0.2 pins mcp to the 1.x line via overrideScope in pkgs/by-name/mi/mistral-vibe/package.nix, matching vibe upstream pin mcp==1.28.1. That matches the earlier diagnosis — mcp 2.x moved OAuthClientProvider onto httpx2.Auth, which httpx rejects. With your confirmation that 3.0.2 builds, the original failure no longer reproduces and this can be closed.
