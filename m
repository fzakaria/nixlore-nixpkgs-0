From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Thu, 03 Sep 2026 11:19:53 +0000
Message-ID: <544604.c5524914636@nixpkgs.nixlore.dev>
In-Reply-To: <544604@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#issuecomment-5524914636
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. All addressed in the updated branch:

- `self = ... in self` dropped in both packages — each file is now a plain `buildPythonPackage (finalAttrs: { ... })`. The `passthru.tests` entries use `finalAttrs.finalPackage.overrideAttrs` (`overridePythonAttrs` isn't available on `finalPackage`; `overrideAttrs` is the established pattern, e.g. aiovban/anndata) and `nativeBuildInputs = [ finalAttrs.finalPackage ]`.
- DynamicUser adopted: the static `users.users`/`users.groups` blocks and `User`/`Group` are gone. The local peer-auth path is kept by renaming the PG role to the dynamic user's unit-derived name (`ensureUsers "hindsight-api"`, URI `postgresql://hindsight-api@/...`); `StateDirectory`/`RuntimeDirectory` are chowned by systemd for dynamic users, and the NixOS VM test proves the peer-authenticated local-DB boot end-to-end. Also ordered `hindsight-api.service` after `postgresql-setup.service` so the pgvector extension exists before first boot (the VM test exposed that race).
- Comments trimmed throughout; the only longer ones left are the 3-4-line why-comments on pythonRelaxDeps, the omitted [all] extras, postPatch, and doCheck.
- pandas-stubs workaround removed entirely: it only existed because pdfplumber's check failed against pandas-stubs 3.0.3 + pytest 9.1 (generator-based @parametrize breaks collection; pytest-dev/pytest#13409, pandas-dev/pandas-stubs#1750). On current master (pandas-stubs 3.0.5) `nix build .#python3Packages.pdfplumber` runs its full suite green, so the `pdfplumber-nocheck`/`markitdown-nocheck` overrides and the `pdfplumber` arg are gone; `markitdown` is used directly.
- `mainProgram` comment reduced to the single line suggested.
