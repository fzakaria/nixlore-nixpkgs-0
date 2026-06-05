From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 18:24:37 +0000
Message-ID: <528448.rc3364594089@nixpkgs.nixlore.dev>
In-Reply-To: <528448.patch.b95e7291f5f8@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.patch.b95e7291f5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364594089
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

re nixpkgs-vet error:

Checks are [more strict for new packages][0].  However, that does not work well with the cases where multiple packages sharing nix code, like Emacs.  Unfortunately, currently there is [no way][1] to skip some checks.

So to work around the limitation of nixpkgs-vet, we have to enable `strictDeps` and `__structuredAttrs` for Emacs first, maybe in another PR.  

[0]: https://github.com/NixOS/nixpkgs-vet/pull/203
[1]: https://github.com/NixOS/nixpkgs-vet/issues/138
