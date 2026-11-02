From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: overlaying `texlive.pkgs.<bin package>` with a replacement that forces the original's outPath causes infinite recursion
Date: Mon, 02 Nov 2026 16:45:00 +0000
Message-ID: <582266.c6582763564@nixpkgs.nixlore.dev>
In-Reply-To: <582266@nixpkgs.nixlore.dev>
References: <582266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582266#issuecomment-6582763564
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the pattern makes a reasonable overlay

The unfortunate truth is that there is nothing reasonable about the current texlive attribute set. We have this arrangement where the derivations in `texlive.bin` extract metadata and sources from `texlive.pkgs`, while the derivations in `texlive.pkgs` depend on `texlive.bin` for the binaries (my fault, but I was trying to fit `withPackages` on top of the existing structure... I didn't have many options) . This makes it virtually impossible to handle overlays sanely. #572268 is another manifestation of the same issue.

Removing `texlive.combine` will make it possible to refactor texlive properly, so there is hope post 26.11.
