From: "dylantf" <dylantf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: Unity 6000.6+ crashes on project open ( shader compiler can't find libtinfo.so.6 )
Date: Fri, 02 Oct 2026 18:58:08 +0000
Message-ID: <561247.c5959333310@nixpkgs.nixlore.dev>
In-Reply-To: <561247@nixpkgs.nixlore.dev>
References: <561247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561247#issuecomment-5959333310
X-GitHub-Login: dylantf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, in case this helps someone to just get it working for now, this override seems to work for me to manually feed the ncurses path into hub and its child processes. `unstable` is my alias for unstable nixpkgs.

```
    (unstable.unityhub.overrideAttrs (old: {
      postInstall = (old.postInstall or "") + ''
        wrapProgram $out/opt/unityhub/unityhub \
          --prefix LD_LIBRARY_PATH : "${unstable.ncurses}/lib"
      '';
    }))
```
