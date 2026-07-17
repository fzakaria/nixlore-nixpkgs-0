From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libertinus: use installFonts
Date: Fri, 17 Jul 2026 19:37:27 +0000
Message-ID: <515634.c5006851573@nixpkgs.nixlore.dev>
In-Reply-To: <515634@nixpkgs.nixlore.dev>
References: <515634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515634#issuecomment-5006851573
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change the package provides both otf and ttf fonts, with the same name in the same output. This is creating a mess when trying to use the math font features (only supported in otf). Specifically, when compiling a document using xetex and unicode-math, fontconfig gives .ttf file higher priority shadowing the .otf and causing the build to fail.

Was it intentional? If not, can the ttf files be removed or put in a separate output to avoid conflicts?
