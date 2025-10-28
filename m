From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit, fetchFromGitHub: preserve attributes through overrideAttrs
Date: Tue, 28 Oct 2025 00:45:19 +0000
Message-ID: <455637.c3453953446@nixpkgs.nixlore.dev>
In-Reply-To: <455637@nixpkgs.nixlore.dev>
References: <455637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637#issuecomment-3453953446
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adeci My apology for being rude in my previous comment.

Build helpers with ellipses are surely more flexible, and ellipses are necessary to define a build helper with a `mkDerivation`-like interface. This is why language- or framework-specific build helpers often have ellipses. As for generic fetchers like `fetchurl` or `fetchFromGitHub` where hash stability often outweighs infinite flexibility, I would lean toward tightening the input control.

A down side of passing arguments (say `repo`) via `passthru` is that they will appear in `finalAttrs` as `finalAttrs.passthru.repo` instead of `finalAttrs.repo`, and one need to override `passthru.repo` in `<pkg>.overrideAttrs` (once we fix the interface), which is less intuitive.

If you are adding an ellipsis to pass arguments from the derived fetchers down the `stdenvNoCC.mkDerivation`, you can do it with `derivationArgs` instead. Some trivial build helpers like `writeShellScriptBin` already use this argument.
