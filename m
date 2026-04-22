From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.spectacle: fix OCR runtime loading
Date: Wed, 22 Apr 2026 09:38:41 +0000
Message-ID: <512240.c4295145857@nixpkgs.nixlore.dev>
In-Reply-To: <512240@nixpkgs.nixlore.dev>
References: <512240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512240#issuecomment-4295145857
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I wonder if it makes sense to use unwrapped Tesseract here, and then have a wrapper set `TESSDATA_PREFIX`... That might be out of scope for this particular change though.

I think that would be better handled separately. In nixpkgs, `tesseract5.override { enableLanguages = ...; }` already falls back to the unwrapped base when no languages are enabled, and only uses the wrapper when tessdata needs to be provided.
Reworking Spectacle to always use unwrapped Tesseract plus a separate app wrapper would be a larger packaging change than this backport.
