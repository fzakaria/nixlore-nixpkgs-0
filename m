From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape-extensions.textext: 1.11.1 -> 1.12.0
Date: Thu, 24 Jul 2025 07:37:16 +0000
Message-ID: <427938.r3050460140@nixpkgs.nixlore.dev>
In-Reply-To: <427938@nixpkgs.nixlore.dev>
References: <427938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427938#pullrequestreview-3050460140
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with nix-shell:
```
{ pkgs ? import <nixpkgs> {}}:

pkgs.mkShell {
  buildInputs = [
    (pkgs.inkscape-with-extensions.override {
      inkscapeExtensions = [
        pkgs.inkscape-extensions.textext
      ];
    })
  ];
}
```
start inkcut, Extensions->Text->TexText, both 'preview' and 'save' work

Reviewed-by: raboof <raboof@users.noreply.github.com>
