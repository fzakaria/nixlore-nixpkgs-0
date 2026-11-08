From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmarc-report-converter: enable structuredAttrs
Date: Sun, 08 Nov 2026 19:16:10 +0000
Message-ID: <584747.c6725902155@nixpkgs.nixlore.dev>
In-Reply-To: <584747@nixpkgs.nixlore.dev>
References: <584747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584747#issuecomment-6725902155
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Traditionally, nix passes derivation attributes using environment variables, where arrays are converted to space-separated strings that are re-split according to shell rules by the builder. This results in string arrays like `checkFlags` to not be able to distinguish between multiple array elements or one array element with spaces, which causes problems when a single argument is supposed to actually contain spaces. You can check this by evaluating this package with and without the change to `checkFlags` in this PR (without enabling structuredAttrs) and seeing that they evaluate to the same derivation.

With structured attributes, they are instead passed as a json file and a helper bash script to initialize structured bash variables where possible. This has various advantages, in particular it fixes the case where arrays are stringified and then incorrectly split, but breaks cases like this, where flags are specified incorrectly, but worked due to the very lax handling of them. Somewhat limited documentation is available at https://nix.dev/manual/nix/2.35/language/advanced-attributes.html#adv-attr-structuredAttrs and https://nix.dev/manual/nix/2.35/store/derivation/#structured-attrs.

There is a larger effort to enable structuredAttrs everywhere in nixpkgs (https://github.com/NixOS/nixpkgs/issues/205690). As part of that, I am working on enabling them by default for all go packages (https://github.com/NixOS/nixpkgs/pull/580477), and I am opening PRs like this one to fix everything that breaks because of that.
