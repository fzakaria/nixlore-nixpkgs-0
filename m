From: "skiletro" <skiletro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Equibop: Corrupt desktop icon on Plasma Desktop
Date: Mon, 05 Jan 2026 20:13:03 +0000
Message-ID: <453095.c3711936805@nixpkgs.nixlore.dev>
In-Reply-To: <453095@nixpkgs.nixlore.dev>
References: <453095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453095#issuecomment-3711936805
X-GitHub-Login: skiletro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have time to make the PR because I'm _sure_ there will be some issues with the code that I've written, but this fix works for me!

```nix
pkgs.equibop.overrideAttrs (_: {
  postBuild = ''
    pushd build
    ${lib.getExe' pkgs.python313Packages.icnsutil "icnsutil"} e icon.icns
    popd
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/opt/Equibop
    cp -r dist/*unpacked/resources $out/opt/Equibop/

    for file in build/icon.icns.export/*\@2x.png; do
      base=''${file##*/}
      size=''${base/x*/}
      targetSize=$((size * 2))
      install -Dm0644 $file $out/share/icons/hicolor/''${targetSize}x''${targetSize}/apps/equibop.png
    done

    runHook postInstall
  '';
})
```

`libicns` seems to not extract it properly, so I simply just swapped it out for something else
