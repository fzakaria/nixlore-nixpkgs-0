From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts: Missing static formats
Date: Fri, 17 Jul 2026 04:35:02 +0000
Message-ID: <542796.c4999010600@nixpkgs.nixlore.dev>
In-Reply-To: <542796@nixpkgs.nixlore.dev>
References: <542796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542796#issuecomment-4999010600
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With:
```
(noto-fonts.overrideAttrs (oldAttrs : {
        outputs = [
          "out"
        ];
        installPhase = ''
          local out_font=$out/share/fonts/noto
          for folder in $(ls -d fonts/*/); do
            if [[ -d "$folder"unhinted/variable-ttf ]]; then
              install -m444 -Dt $out_font "$folder"unhinted/variable-ttf/*.ttf
            fi

            if [[ -d "$folder"hinted/ttf ]]; then
              install -m444 -Dt $out_font "$folder"hinted/ttf/*.ttf
            fi
          done
          rename 's/\[.*\]//' $out/share/fonts/noto/*
        '';
      }))
```
https://github.com/user-attachments/assets/b8254173-b747-401d-999a-e27a914b81b8
