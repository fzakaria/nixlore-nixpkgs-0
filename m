From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.local-audio-yomichan: fix darwin db init
Date: Thu, 10 Dec 2026 22:19:06 +0000
Message-ID: <600400.r6289338810@nixpkgs.nixlore.dev>
In-Reply-To: <600400@nixpkgs.nixlore.dev>
References: <600400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600400#pullrequestreview-6289338810
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be done inline like this:

```nix
 processUserFiles = ''
    # Addon will try to load extra stuff unless Python package name is "plugin".
    temp=$(mktemp -d)
    ln -s $PWD $temp/plugin

    ${
      if stdenv.hostPlatform.isDarwin then
        ''
          # Addon expects `user_files` dir at `$HOME/Library/Application Support/local-audio-yomichan`.
          mkdir -p "$temp/Library/Application Support"
          ln -s $PWD/user_files "$temp/Library/Application Support/local-audio-yomichan"
        ''
      else
        ''
          # Addon expects `user_files` dir at `$XDG_DATA_HOME/local-audio-yomichan`.
          ln -s $PWD/user_files $temp/local-audio-yomichan
        ''
    }

    ${if stdenv.hostPlatform.isDarwin then "HOME=$temp" else "XDG_DATA_HOME=$temp"} \
    PYTHONPATH=$temp \
    WO_ANKI=1 \
    ${lib.getExe python3} -c \
      "from plugin import db_utils; \
       db_utils.init_db()"
  '';
```
