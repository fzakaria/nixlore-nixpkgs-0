From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nanovna-saver: doesn't install .desktop file
Date: Mon, 27 Oct 2025 22:18:55 +0000
Message-ID: <456245.c3453544593@nixpkgs.nixlore.dev>
In-Reply-To: <456245@nixpkgs.nixlore.dev>
References: <456245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456245#issuecomment-3453544593
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use this as a temporary fix
```nix
pkgs.nanovna-saver.overrideAttrs {
  postInstall = ''
    install -Dm444 NanoVNASaver.desktop $out/share/applications/NanoVNASaver.desktop
  '';
};
```
