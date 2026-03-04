From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6.6's Spectacle OCR not working despite tesseract being installed.
Date: Wed, 04 Mar 2026 20:50:27 +0000
Message-ID: <491913.c4000204765@nixpkgs.nixlore.dev>
In-Reply-To: <491913@nixpkgs.nixlore.dev>
References: <491913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491913#issuecomment-4000204765
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@frank8922 adding the following to your `environment.systemPackages` should be enough:
```nix
(pkgs.kdePackages.spectacle.override {
  tesseractLanguages = [ "eng" ];
})
```

You can find the language codes here https://github.com/tesseract-ocr/tessdoc/blob/main/Data-Files-in-different-versions.md.
