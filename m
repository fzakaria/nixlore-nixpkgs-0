From: "k0pernicus" <k0pernicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2026.3.1 -> 2026.5.0
Date: Mon, 01 Jun 2026 19:53:02 +0000
Message-ID: <525731.c4595968168@nixpkgs.nixlore.dev>
In-Reply-To: <525731@nixpkgs.nixlore.dev>
References: <525731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525731#issuecomment-4595968168
X-GitHub-Login: k0pernicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Erwyn,

If you want to update your system and not bitwarden-desktop you can it like that:

1. Consider your current nixOS hash: `nixos-version --hash`
2. Consider a temporary URL with this hash in your flake.nix: `nixpkgs-pinned.url = "github:NixOS/nixpkgs/<COMMIT_HASH>";`
3. Pass this to your home-manager if needed, otherwise you can prefix `bitwarden-desktop` with `nixpkgs-pinned` and your system will not update the package.

As soon as `bitwarden-desktop` is updated you can remove `nixpkgs-pinned` and your system will update to the latest version of the package.
