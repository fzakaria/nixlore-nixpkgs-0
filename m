From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-script-exporter: switch to maintained fork
Date: Thu, 04 Sep 2025 08:46:38 +0000
Message-ID: <435767.c3252549825@nixpkgs.nixlore.dev>
In-Reply-To: <435767@nixpkgs.nixlore.dev>
References: <435767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435767#issuecomment-3252549825
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I started using this locally without problems so far.

If you’re using flakes, you can add it similar to this, adding the fork as an input:
```nix
imports = [
  "${inputs.nixpkgs-fork}/nixos/modules/services/monitoring/prometheus/exporters.nix"
];
disabledModules = [
  "services/monitoring/prometheus/exporters.nix"
];

overlays = [
  (
    self: super:
    let
      pkgs-fork = import inputs.nixpkgs-fork { inherit system; };
    in
    {
      inherit (pkgs-fork) prometheus-script-exporter;
    }
  )
];
```
