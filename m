From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Sat, 08 Nov 2025 11:34:50 +0000
Message-ID: <456065.c3506469352@nixpkgs.nixlore.dev>
In-Reply-To: <456065@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#issuecomment-3506469352
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I wrong to assume that deprecated aliases should usually warn for a while before they start throwing?

This is an idea that has, unfortunately, never been fully implemented and lived in practice. We *want* this to happen in the future, in a structured way, that codifies those expectations. A very early draft is in https://github.com/NixOS/nixpkgs/pull/442066.

Unfortunately, because nobody ever ran the related scripts over years, this didn't happen.

> Am I wrong to assume that aliases that don't warn[1](#user-content-fn-1-d05d29591627a2c08e05ec591cad6921) are implicitly _not_ deprecated (yet)?

They'd already not be available for users running with `allowAliases = false`. They're already not referenced inside nixpkgs. The intent to deprecate has been made very clear by putting them into `aliases.nix`. We can consider them deprecated.

Note that this only affects aliases that can be changed to their replacement in all supported NixOS versions, so even for downstream projects, the adjustment should be very simple.
