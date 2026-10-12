From: "alibabashack" <alibabashack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfium: missing PDFiumConfig.cmake since migration from pdfium-binaries
Date: Mon, 12 Oct 2026 11:22:19 +0000
Message-ID: <572760.c6123259030@nixpkgs.nixlore.dev>
In-Reply-To: <572760@nixpkgs.nixlore.dev>
References: <572760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572760#issuecomment-6123259030
X-GitHub-Login: alibabashack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter You are right, the PDFiumConfig.cmake seems to be part of the _pdfium-binaries_ patchset at
https://github.com/bblanchon/pdfium-binaries/blob/master/patches/PDFiumConfig.cmake
and is installed during the staging step:
https://github.com/bblanchon/pdfium-binaries/blob/master/steps/07-stage.sh

I am unsure how nixpkgs usually handles non-upstream packaging additions like this CMake find script. Would it be okay to include this as part of the package? I guess there is no way to upstream this as the chromium team has their own build system and won't have an interest in including CMake related stuff.
