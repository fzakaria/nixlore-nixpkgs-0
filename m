From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plan for merging coqPackages and rocqPackages.
Date: Thu, 02 Jul 2026 14:30:37 +0000
Message-ID: <537813.c4866866341@nixpkgs.nixlore.dev>
In-Reply-To: <537813@nixpkgs.nixlore.dev>
References: <537813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537813#issuecomment-4866866341
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> coqPackages should just be an alias for rocqPackages for Rocq >= 9, but with a deprecation warning.

Do you have a target timeline in mind that when `coqPackages` would result in a hard error? say we can get the migration done by 26.11 release, do we drop support in 27.05?

Aside from code duplication, there are files that should just be dropped e.g. https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/coq/extra-lib.nix if `mkRocqDerivation` is re-implemented with `extendMkDerivation`

In https://github.com/NixOS/nixpkgs/pull/436779 I found that the majority of the code in https://github.com/NixOS/nixpkgs/blob/dc205f7b4fdb04c8b7877b43edb7b73be7730081/pkgs/build-support/coq/meta-fetch/default.nix exist solely for the purpose of the toolbox and there's no need to bundle fetch logic in there (imo if we want to pin multiple versions, imo we should use some sort of version manifest) and import that in arg for easy override)
