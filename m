From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-js-video-player: init at 0-unstable-2025-07-26
Date: Mon, 18 Aug 2025 09:58:54 +0000
Message-ID: <434647.c3195991229@nixpkgs.nixlore.dev>
In-Reply-To: <434647@nixpkgs.nixlore.dev>
References: <434647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434647#issuecomment-3195991229
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested a `mkv` video but it cannot be played.
```
nix-repl> :b emacs-gtk.pkgs.withPackages (epkgs: [ (epkgs.eaf.withApplications [ epkgs.eaf-js-video-player ]) ])

This derivation produced the following outputs:
  out -> /nix/store/dma5bqpdy1s3s6alf99wpc57mfs87im6-emacs-gtk3-with-packages-30.1
```
- cd $(mktemp -d)
- HOME=$PWD /nix/store/dma5bqpdy1s3s6alf99wpc57mfs87im6-emacs-gtk3-with-packages-30.1/bin/emacs
- eval this
```elisp
(progn
  (require 'eaf)
  (require 'eaf-js-video-player)
  (eaf-open "/path/to/a.mkv"))
```
- see this error
https://github.com/user-attachments/assets/5a078687-c1a8-44d1-b4e9-aad343d9905c
