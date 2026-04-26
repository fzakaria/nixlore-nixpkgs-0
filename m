From: "yunhao94" <yunhao94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lilypond{,-unstable}: fails to find essential fonts
Date: Sun, 26 Apr 2026 14:06:42 +0000
Message-ID: <475517.c4322203653@nixpkgs.nixlore.dev>
In-Reply-To: <475517@nixpkgs.nixlore.dev>
References: <475517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475517#issuecomment-4322203653
X-GitHub-Login: yunhao94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may see output like:

```console
❯ ./result/bin/lilypond test.ly
GNU LilyPond 2.25.34 (running Guile 3.0)
Fontconfig error: Cannot load default config file: No such file: (null)
warning: cannot find fontconfig default config, skipping.
```

The problem is lilypond wants to read fontconfig default config file from **/etc/fonts/fonts.conf**, which nix-darwin doesn't create automaticly.

To solve the problem, you can specify the **FONTCONFIG_FILE** environment variable directly or warp the lilypond commands:

```nix
let
  fontsConf = pkgs.makeFontsConf {
    fontDirectories = with pkgs; [
      ghostscript.fonts
      gyre-fonts
      noto-fonts-cjk-serif-static
    ];
  };
in
pkgs.symlinkJoin {
  name = "lilypond-unstable-with-fonts-with-fc";
  paths = [ pkgs.lilypond-unstable-with-fonts ];
  buildInputs = [ pkgs.makeWrapper ];
  postBuild = ''
    for f in "$out/bin/"*; do
      wrapProgram "$f" \
        --set FONTCONFIG_FILE "${fontsConf}"
    done
  '';
}
```
