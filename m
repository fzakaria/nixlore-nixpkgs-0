From: "hclsys" <hclsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: move hoogle docPackages into passthru
Date: Tue, 26 May 2026 14:24:35 +0000
Message-ID: <524444.c4545008796@nixpkgs.nixlore.dev>
In-Reply-To: <524444@nixpkgs.nixlore.dev>
References: <524444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524444#issuecomment-4545008796
X-GitHub-Login: hclsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you're right — thanks for the correction. I was wrong on the mechanism: `inherit docPackages` puts it in the `mkDerivation` arg attrset, so stdenv does stringify it (the derivation-list → space-separated store paths) and export it as a build env var. So it genuinely is a large env entry contributing to the limit, and `passAsFile` on it does help. My "eval-only, never a shell var" framing missed the env-export path entirely.

And I think your second reading is the nicer one: since the build never reads `$docPackages` / `$docPackagesPath` as a shell variable (it's only used at eval time inside `buildCommand`), dropping it from the attrset entirely would also fix the length blowup — and is arguably cleaner than `passAsFile`-ing a value nothing reads at runtime. Either works; the drop just leaves less surface to wonder about later.

Whichever you prefer is fine by me — sorry for the noise, and thanks for pushing back.
