From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: Support Community Nodes in the n8n Module
Date: Fri, 05 Dec 2025 04:44:22 +0000
Message-ID: <435198.c3615290488@nixpkgs.nixlore.dev>
In-Reply-To: <435198@nixpkgs.nixlore.dev>
References: <435198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435198#issuecomment-3615290488
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative workaround to make installation work in the UI:

```nix
systemd.services.n8n.serviceConfig.ExecStart = lib.mkForce (
  lib.getExe (
    pkgs.writeShellApplication {
      name = "n8n";
      runtimeInputs = with pkgs; [
        nodejs
        gnutar
        gzip
      ];
      text = ''
        exec ${lib.getExe pkgs.n8n} "$@"
      '';
    }
  )
);
```
