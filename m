From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: peertube: cannot install plugins, missing pnpm
Date: Mon, 01 Jun 2026 13:05:44 +0000
Message-ID: <522392.c4592852677@nixpkgs.nixlore.dev>
In-Reply-To: <522392@nixpkgs.nixlore.dev>
References: <522392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522392#issuecomment-4592852677
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently adding this works for me as a workaround:

```nix

  systemd.services.peertube = {
    # Add pnpm, see https://github.com/NixOS/nixpkgs/issues/522392
    script = lib.mkBefore ''
      export PATH=$PATH:${lib.makeBinPath [pkgs.pnpm_10]}
    '';
  };
