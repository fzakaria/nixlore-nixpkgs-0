From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sun, 16 Aug 2026 05:19:31 +0000
Message-ID: <552866.rc3791008718@nixpkgs.nixlore.dev>
In-Reply-To: <552866.rc3790961841@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.rc3790961841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3791008718
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -489,6 +489,49 @@ let
>                pkgs.zlib
>              ];
>              nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.pkg-config ];
> +            propagatedUserEnvPkgs = (old.propagatedUserEnvPkgs or [ ]) ++ [ pkgs.qrencode ];

I suggest to create pr to upstream that make qrencode path configurable instead of a hard coded executable-find in function, and users can set path or avoid introducing implicit packages.
