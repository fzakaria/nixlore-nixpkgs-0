From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.img2pdf
Date: Mon, 21 Jul 2025 17:05:06 +0000
Message-ID: <427062.c3097619929@nixpkgs.nixlore.dev>
In-Reply-To: <427062@nixpkgs.nixlore.dev>
References: <427062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427062#issuecomment-3097619929
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at this and the root cause appears to be https://github.com/ImageMagick/ImageMagick/issues/8265.

On staging-next, @K900 has [skipped the failing tests](https://github.com/NixOS/nixpkgs/commit/68d85497cac3c732fb5a3d0a90507e9751d3bb0f). Perhaps building imagemagick with `-ffp-contract=off` is a better interim solution, but I think a long-term solution would be for IM to add some tolerance for floating-point precision issues.
