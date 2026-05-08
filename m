From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-bib: init at 0.5.2
Date: Fri, 08 May 2026 08:40:38 +0000
Message-ID: <505562.r4250803361@nixpkgs.nixlore.dev>
In-Reply-To: <505562@nixpkgs.nixlore.dev>
References: <505562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505562#pullrequestreview-4250803361
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

Here's a few comments, and the updated file to use:

```nix
{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  openssl,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "mdbook-bib";
  version = "0.5.2";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "francisco-perez-sorrosal";
    repo = "mdbook-bib";
    tag = "v${finalAttrs.version}";
    hash = "sha256-xgGJYnOYUuxHs2sXzYKSZd0jLm/x/PoPsNHQcWpXkn8=";
  };

  cargoHash = "sha256-QyP+Mw/95NvjaAkr5eoeC49nLXCE9/TMPIWahJayqBQ=";

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    openssl
  ];

  meta = {
    description = "Mdbook plugin allowing to load and present a bibliography in BibLaTex or Hayagriva YAML formats in your books and cite its references";
    homepage = "https://github.com/francisco-perez-sorrosal/mdbook-bib";
    changelog = "https://github.com/francisco-perez-sorrosal/mdbook-bib/blob/v${finalAttrs.version}/CHANGELOG.md";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [ markhakansson ];
    mainProgram = "mdbook-bib";
  };
})
```
