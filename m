From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devede: make various improvements to the derivation
Date: Sun, 17 May 2026 14:02:35 +0000
Message-ID: <521088.c4470909183@nixpkgs.nixlore.dev>
In-Reply-To: <521088@nixpkgs.nixlore.dev>
References: <521088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521088#issuecomment-4470909183
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something else I noticed when trying to make a dvd image with subtitles: the `spumux` program that is called cannot find the `arial` font (the name of the font is hardcoded in the `devede` source code). Eventually I worked around this on my system by adding an overlay substituting a full path to the font:

```nix
  # Fix missing font issues in spumux (subtitle muxer) by replacing hardcoded font name "arial" with
  # a direct path to the .ttf file
  overlay-devede = final: prev: {
    devede = prev.devede.overrideAttrs (prevAttrs: {
      postPatch = prevAttrs.postPatch + ''
        substituteInPlace src/devedeng/subtitles_mux.py \
          --replace-fail arial ${final.corefonts}/share/fonts/truetype/Arial.ttf
      '';
    });
  };
```

Do you think adding a similar substitution to this PR would be useful, or should I have set up my environment differently somehow so that the font can be found more naturally?
