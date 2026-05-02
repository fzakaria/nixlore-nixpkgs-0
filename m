From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sat, 02 May 2026 21:25:40 +0000
Message-ID: <482821.rc3177242583@nixpkgs.nixlore.dev>
In-Reply-To: <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3177242583
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix b/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix
> @@ -1,16 +1,24 @@
> +# Convert marketplace reference to fetch arguments for VSIX package
> +#
> +# This file returns ONLY the attributes needed for fetchurl of the VSIX package.
> +# Signature-related attribute (signatureHash) are accepted but excluded from
> +# the returned fetchurl attrs - use fetchSignatureFromVscodeMarketplace instead.

I'd feel better if this documentation and the other unrelated cleanup (extracting `baseUrl`) were in a separate commit, as they're unrelated to signature verification.
