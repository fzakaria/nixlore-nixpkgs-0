From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: font selection menu in krita text tool menu not working
Date: Wed, 29 Apr 2026 11:30:35 +0000
Message-ID: <513984.c4343275512@nixpkgs.nixlore.dev>
In-Reply-To: <513984@nixpkgs.nixlore.dev>
References: <513984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513984#issuecomment-4343275512
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
      (pkgs.krita.overrideDerivation (old: {
          buildInputs = old.buildInputs ++ [
            python3Packages.sounddevice # this and the installPhase below are for the brushsfx krita python plugin to work
            # portaudio
            # python3Packages.pyaudio
          ];
          src = builtins.fetchGit {
            url = "https://invent.kde.org/graphics/krita.git";
            rev = "c2323bfb51eb3c28b73dd79de2619b4c07ba7c4d";
          };
          version = "c2323b-git";
          installPhase = ''
            mkdir -p $out/lib
            ln -s ${python3Packages.sounddevice}/${python3Packages.python.sitePackages}/sounddevice*.dist-info $out/lib/krita-python-libs/krita/sounddevice.dist-info
            ln -s ${python3Packages.sounddevice}/${python3Packages.python.sitePackages}/sounddevice.py $out/lib/krita-python-libs/krita/sounddevice.py
            ln -s ${python3Packages.sounddevice}/${python3Packages.python.sitePackages}/_sounddevice.py $out/lib/krita-python-libs/krita/_sounddevice.py
          '';
          # postPatch = 
          #   let
          #     pythonPath = python3Packages.makePythonPath (
          #       with python3Packages;
          #       [
          #         sip
          #         setuptools
          #         pyaudio
          #       ]
          #     );
          #   in
          #   ''
          #     substituteInPlace cmake/modules/FindSIP.cmake \
          #       --replace 'PYTHONPATH=''${_sip_python_path}' 'PYTHONPATH=${pythonPath}'
          #     substituteInPlace cmake/modules/SIPMacros.cmake \
          #       --replace 'PYTHONPATH=''${_krita_python_path}' 'PYTHONPATH=${pythonPath}'
          #
          #     substituteInPlace plugins/impex/jp2/jp2_converter.cc \
          #       --replace '<openjpeg.h>' '<${openjpeg.incDir}/openjpeg.h>'
          #   '';
        })
      )

```
I checked the log when I rebuilt my system

It definitely built fine and pulled the git repo (you can check the commit, it's a bit later than the one you pulled)

Edit: I rebuilt my system after removing all the python related bits from my krita override, making it identical to your one, and the font select still isn't working

2nd edit: And if it was related to my font config I don't think all of the flatpak and appimage versions of krita 5.3/6 would work flawlessly when it comes to font select (I need the nix version to load a krita python plugin I like to use on NixOS successfully), as well as LibreOffice, Inkscape, GIMP, every other program that uses fonts, etc

3rd Edit: I just copied over your pkg override nix code directly and it now appears to actually be rebuilding krita. I do not know why but apparently the override vs overrideDerivation seems to be making a difference. I will update here if it works
