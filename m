From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.38 -> 2.0.64
Date: Thu, 30 Oct 2025 22:49:24 +0000
Message-ID: <456882.c3470557112@nixpkgs.nixlore.dev>
In-Reply-To: <456882@nixpkgs.nixlore.dev>
References: <456882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456882#issuecomment-3470557112
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remedial overlay:
```nix
      nixpkgs.overlays = [
        (final: prev: {
          code-cursor = prev.code-cursor.overrideAttrs (oldAttrs: rec {
            pname = "cursor";
            version = "2.0.43";
            src = prev.appimageTools.extract {
              inherit pname version;
              src = prev.fetchurl {
                # curl -s https://api2.cursor.sh/updates/api/download/stable/linux-x64/cursor | jq
                url = "https://downloads.cursor.com/production/8e4da76ad196925accaa169efcae28c45454cce3/linux/x64/Cursor-2.0.43-x86_64.AppImage";
                hash = "sha256-ok+7uBlI9d3a5R5FvMaWlbPM6tX2eCse7jZ7bmlPExY=";
              };
            };
            sourceRoot = "${pname}-${version}-extracted/usr/share/cursor";
          });
        })
      ];
```
