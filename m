From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nanovna-saver: doesn't install .desktop file
Date: Tue, 28 Oct 2025 04:35:14 +0000
Message-ID: <456245.c3454509489@nixpkgs.nixlore.dev>
In-Reply-To: <456245@nixpkgs.nixlore.dev>
References: <456245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456245#issuecomment-3454509489
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much! Not sure if there's a standard way to include the icon too?
(& looks like next release is going to change it to `NanoVNASaver_96x96.png`, though it won't be changed frequently)
But I got it working with
```nix
(pkgs.nanovna-saver.overrideAttrs {
  postInstall = ''
    install -Dm444 NanoVNASaver.desktop $out/share/applications/NanoVNASaver.desktop
    install -Dm444 NanoVNASaver_48x48.png $out/share/pixmaps/NanoVNASaver_48x48.png
  '';
})
```
