From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/appimage: error while loading shared libraries: libgpg-error.so.0
Date: Mon, 02 Nov 2026 08:15:17 +0000
Message-ID: <580890.c6572335038@nixpkgs.nixlore.dev>
In-Reply-To: <580890@nixpkgs.nixlore.dev>
References: <580890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580890#issuecomment-6572335038
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same issue with linphone. Fixed it with this:

```nix
linphone = pkgs.appimageTools.wrapType2 rec {
        pname = "linphone-bin";
        inherit version src;

        extraPkgs =
          pkgs: with pkgs; [
            libgpg-error
          ];

```
