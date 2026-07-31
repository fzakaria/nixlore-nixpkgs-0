From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.ms-python.vscode-python-envs: switch to platform specific binaries
Date: Fri, 31 Jul 2026 21:43:23 +0000
Message-ID: <527062.c5147722688@nixpkgs.nixlore.dev>
In-Reply-To: <527062@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062#issuecomment-5147722688
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dunv Thanks for your work. Sorry for the late review.

I adapted two things on your commits, but will accept & merge them now:
- in the first commit, 15aeed6ccbc7d2b47f52a3594ea158d7b0bc21e4, I removed adding the changelog line as it will be replaced later
- in the last commit, 7ce2382207de51e3ae84362065b02031deb3af50, I removed adding the vscode update script as this is already provided by the `buildVscodeExtension` derivation builder, via the `buildVscodeMarketplaceExtension` derivation builder we use here, see:
  https://github.com/NixOS/nixpkgs/blob/8d86e1905a3982d7aad1906ea7be2205edb392e0/pkgs/applications/editors/vscode/extensions/vscode-utils.nix#L54-L56
  Configuring this per extension seems to be an unnecessary code duplication. And as seen in #531561, the globally configured update script already works.

Also thanks for initiating to fix this issue.
