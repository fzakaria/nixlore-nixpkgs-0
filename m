From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Tue, 21 Jul 2026 16:06:30 +0000
Message-ID: <542443.rc3623723476@nixpkgs.nixlore.dev>
In-Reply-To: <542443.rc3615081640@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev> <542443.rc3615081640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#discussion_r3623723476
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalamine/functions.nix b/pkgs/by-name/ka/kalamine/functions.nix

This is, for instance, how I imagine the typical use case (except that the layout would most likely be `./myLayout.toml`:

```nix
let
  kalamine = (import inputs.nixpkgs-kalamine-builder { inherit (pkgs.stdenv) system; }).kalamine;
  ergom-file = pkgs.fetchurl {
    url = "https://raw.githubusercontent.com/xaltsc/ergol/refs/heads/ergom/keymaps/fr/ergom.toml";
    hash = "sha256-KVP1BWuKuNsM51zF7MmX8U8fktJqn05G2tCN+pVWIAI=";
  };
  ergom = kalamine.fromLayout ergom-file { };
in
{
  services.xserver.xkb = {
    extraLayouts.ergom = {
      symbolsFile = ergom.getFile "xkb_symbols";
      description = ergom.meta.description;
      languages = [ "fra" ];
    };
    layout = "ergom";
  };
}
```
