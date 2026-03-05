From: "tbertels" <tbertels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic updates: is passthru.updateScript actually needed?
Date: Thu, 05 Mar 2026 13:48:03 +0000
Message-ID: <480342.c4005181662@nixpkgs.nixlore.dev>
In-Reply-To: <480342@nixpkgs.nixlore.dev>
References: <480342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480342#issuecomment-4005181662
X-GitHub-Login: tbertels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@tbertels](https://github.com/tbertels) the [zapzap](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/za/zapzap/package.nix) still has the `passthru.updateScript` attribute inherited from [`buildPythonApplication`](https://github.com/NixOS/nixpkgs/blob/8ebcd159f147e450e6b9686e2963d9f539d01da3/pkgs/development/interpreters/python/mk-python-derivation.nix#L417)

Yes, that was a bad example.

The nixpkgs-update documentation at https://github.com/nix-community/nixpkgs-update/blob/main/doc/introduction.md says
 

> It uses package repository information from [Repology.org](https://repology.org/repository/nix_unstable), the GitHub releases API, and the package passthru.updateScript

So it seems like GitHub packages don't need `passthru.updateScript` by default.
And if the auto update doesn't work correctly, then a custom updateScript can be used.

Repology seems more like a backup strategy as it requires other projects to detect the new version first.

So non-GitHub packages do need `passthru.updateScript`.
