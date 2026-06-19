From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Packaging CUPS v3
Date: Fri, 19 Jun 2026 07:11:25 +0000
Message-ID: <533054.c4749320400@nixpkgs.nixlore.dev>
In-Reply-To: <533054@nixpkgs.nixlore.dev>
References: <533054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533054#issuecomment-4749320400
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pdfio` seems trivial to package, judging by the checkmark on `libcups3` they probably already have it on their branch.

I am more interested in whether you could make checks work. A trivial packaging attempt with `doCheck = true` fails with:
```
pdfio> pdfioFileCreateImageObjFromFile(testfiles/pdfio-rgba.png): Unsupported PNG color type 6.
pdfio> pdfioFileCreateImageObjFromFile(testfiles/pdfio-rgba.png): FAIL
```
package recipe
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  nix-update-script,
  zlib,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "pdfio";
  version = "1.6.4";
  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "michaelrsweet";
    repo = "pdfio";
    tag = "v${finalAttrs.version}";
    hash = "sha256-bjmQvcVV+XvuE3Lm0KnOex0OM+p6d7eZK6KLIvWb9UE=";
  };

  buildInputs = [
    zlib
  ];

  # doCheck = true;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "PDFio is a simple C library for reading and writing PDF files";
    homepage = "https://github.com/michaelrsweet/pdfio";
    changelog = "https://github.com/michaelrsweet/pdfio/blob/${finalAttrs.src.rev}/CHANGES.md";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "pdfio";
    platforms = lib.platforms.all;
  };
})
```
