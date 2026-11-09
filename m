From: "writzx" <writzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: 6.13.2 -> 7.0.1
Date: Mon, 09 Nov 2026 18:20:24 +0000
Message-ID: <579758.c6747917848@nixpkgs.nixlore.dev>
In-Reply-To: <579758@nixpkgs.nixlore.dev>
References: <579758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579758#issuecomment-6747917848
X-GitHub-Login: writzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only ALSA devices show up by default. `libpulseaudio` is not in the `cef-binary` run path. The fix was manually adding `libpulseaudio` path to LD_LIBRARY_PATH.

using workaround for now (excuse the llm code):

```
  # libpulseaudio: CEF loads it only at run time. Without it, CEF uses ALSA
  #   and does not show the PipeWire audio nodes.
  dorion = pkgs.symlinkJoin {
    name = "dorion-${dorionPackage.version}";
    paths = [ dorionPackage ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      rm "$out/bin/Dorion"
      makeWrapper "${dorionPackage}/bin/Dorion" "$out/bin/Dorion" \
        --add-flags --no-sandbox \
        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ pkgs.libpulseaudio ]}"
    '';
  };
```


[Note: the `--no-sandbox` is not necessary, dorion automatically does a restart with `--no-sandbox`.]
