From: "urban-prah" <urban-prah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sioyek: Couldn't load pipewire
Date: Fri, 07 Nov 2025 13:36:39 +0000
Message-ID: <432137.c3502613506@nixpkgs.nixlore.dev>
In-Reply-To: <432137@nixpkgs.nixlore.dev>
References: <432137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432137#issuecomment-3502613506
X-GitHub-Login: urban-prah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround fixes the issue for me, exposing pipewire's libs via LD_LIBRARY_PATH:
```nix
  programs.sioyek = {
    enable = true;
    # HACK: fix pipewire issue
    package = pkgs.symlinkJoin {
      name = "sioyek-hotfix";
      paths = [pkgs.sioyek];
      buildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/sioyek \
          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [pkgs.pipewire]}
      '';
    };
};
```
