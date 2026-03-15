From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sun, 15 Mar 2026 11:33:50 +0000
Message-ID: <493089.rc2936624835@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc2935945844@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc2935945844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2936624835
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +    src = fetchPypi {
> +      inherit (finalAttrs) pname version;
> +      hash = "sha256-cs93mNFlvAt24cEN0eowl8cGPELCHWZFI7ko6ItVSk8=";
> +    };
> +
> +    build-system = [ setuptools ];
> +  });

It's not overriding, it declares `types-certifi` into the package (because it doesn't exist in nixpkgs). I didn't know if it was wise to add it as a standalone since it's old, unmaintained and marked as obsolete by the devs. 
See: 
- https://pypi.org/project/types-certifi/
- https://github.com/typeshed-internal/stub_uploader/blob/main/data/changelogs/certifi.md
