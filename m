From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop: 6.2.2 -> 6.3.0
Date: Mon, 17 Aug 2026 08:28:04 +0000
Message-ID: <552245.c5313657296@nixpkgs.nixlore.dev>
In-Reply-To: <552245@nixpkgs.nixlore.dev>
References: <552245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552245#issuecomment-5313657296
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What makes it work:
```nix
  # TODO: Remove once upstream mattermost-desktop links libstdc++ itself
  # (koffi-linux-x64's prebuilt .node needs libstdc++.so.6 at runtime).
  mattermost-desktop-wrapped = pkgs.symlinkJoin {
    name = "mattermost-desktop-wrapped-${pkgs.mattermost-desktop.version}";
    paths = [ pkgs.mattermost-desktop ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/mattermost-desktop \
        --prefix LD_LIBRARY_PATH : ${pkgs.stdenv.cc.cc.lib}/lib
    '';
  };
```
