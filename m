From: "mprasil" <mprasil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.8.6 -> 2026.9.9
Date: Wed, 16 Sep 2026 09:29:37 +0000
Message-ID: <563702.c5695229550@nixpkgs.nixlore.dev>
In-Reply-To: <563702@nixpkgs.nixlore.dev>
References: <563702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563702#issuecomment-5695229550
X-GitHub-Login: mprasil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll just drop it here in case anyone needs latest mise and is willing to use upstream binary, this seems to work okay in home-manager module:

```nix
{pkgs, ...}: let

  miseVersion = "2026.9.9";
  miseBin = pkgs.stdenv.mkDerivation {
    pname = "mise";
    version = miseVersion;

    src = pkgs.fetchurl {
      # Adjust arch and hash if not on x86_64
      url = "https://github.com/jdx/mise/releases/download/v${miseVersion}/mise-v${miseVersion}-linux-x64-musl";
      hash = "sha256-hNyMSziTk+nshwjjuS2gErsDLfPdybuiMaT8kxE3O40=";
      executable = true;
    };

    dontUnpack = true;
    dontBuild = true;

    installPhase = ''
      mkdir -p $out/bin
      install -m755 $src $out/bin/mise
    '';

    meta = with pkgs.lib; {
      description = "Front-end to your dev env";
      homepage = "https://mise.jdx.dev";
      license = licenses.mit;
      platforms = ["x86_64-linux"];
      mainProgram = "mise";
    };
  };
in {
  programs.mise.package = miseBin;
}
```
