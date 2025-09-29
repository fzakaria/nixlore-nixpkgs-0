From: "x-0D" <x-0D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: Support Community Nodes in the n8n Module
Date: Mon, 29 Sep 2025 20:57:18 +0000
Message-ID: <435198.c3349029131@nixpkgs.nixlore.dev>
In-Reply-To: <435198@nixpkgs.nixlore.dev>
References: <435198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435198#issuecomment-3349029131
X-GitHub-Login: x-0D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try something like this overlay:
```nix
# TODO: this overlay not tested, need some testing before use
self: super: {
  n8n = super.n8n.overrideAttrs (oldAttrs: {
    passthru = oldAttrs.passthru // {
      withPackages = ps: 
        let
          packages = ps self.nodePackages;
        in
        super.runCommand "n8n-with-packages" {
          nativeBuildInputs = [ super.makeWrapper ];
        } ''
          mkdir -p $out/bin
          makeWrapper ${super.n8n}/bin/n8n $out/bin/n8n \
            --set NODE_PATH ${super.lib.makeSearchPath "lib/node_modules" packages}
        '';
    };
  });

  nodePackages = super.nodePackages // {
    n8n-nodes-datastore = super.buildNpmPackage {
      pname = "n8n-nodes-datastore";
      version = "1.0.0";
      src = super.fetchFromGitHub {
        # Add your source details here
        owner = "your-org";
        repo = "n8n-nodes-datastore";
        rev = "v1.0.0";
        hash = "sha256-...";
      };
      npmDepsHash = "sha256-...";
    };
    # Add other community node packages here
  };
}
```

usage:

configuration.nix
```nix
{ config, pkgs, ... }:

{
  nixpkgs.overlays = [ (import ./n8n-overlay.nix) ];
  
  services.n8n = {
    enable = true;
    package = pkgs.n8n.withPackages (ps: [ ps.n8n-nodes-datastore ]);
  };
}
```
