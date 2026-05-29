From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Fri, 29 May 2026 21:05:10 +0000
Message-ID: <482821.c4579871952@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4579871952
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding unfree concerns etc; vscode itself is "unfree" and any extension signing support is only used when vsce-sign is available. In other words, this has provisions to allow vscodium to use extensions normally as it does already.

You seem to misunderstand the concern. `vscode` my be unfree, but `vscodium` isn't. Many of the extensions are FOSS. Requiring `vsce-sign` in the build process prevents all extensions from being built on our build infrastructure (forcing local rebuilds for all). That has a giant impact on all vscodium-built editors and their users.

> Nixos has a hash element for the extension itself but the signature is the cannonical way to validate that the Marketplace has actually signed the package.

Does the Marketplace host unsigned packages? We download directly from Microsoft's servers.

> I didn't validate how Microsoft has designed vsce-sign and I actually don't think that should be a concern of this PR.

It makes a difference if the signing tool has to be used in the build. Building a signed package for Nix invalidates the old signature, so we have to re-sign it. (Emily, who posted the comment above, is one of our Darwin leads.)

> This PR just allows VSCode extension builds on Nixos to actually validate the extensions the same way the vscode application does.

Maybe I'm missing something. Can you share a proof of concept where the tools built with this patch correctly validate nix-built extensions? That would set everyone's mind at ease.

> I don't think the package builder should skip things like this just because we have another hash that we think is as good as the built in application extension verification.

Can you show an example where the Nix validation passes on an incorrect extension (from Marketplace) but the signature check catches it?
