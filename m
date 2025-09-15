From: "careb0t" <careb0t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Mon, 15 Sep 2025 00:38:43 +0000
Message-ID: <437992.c3290119864@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3290119864
X-GitHub-Login: careb0t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The client should be replaced with the newer https://github.com/Stremio/stremio-linux-shell. It only has beta release tags right now, but it uses CEF instead of the old qt5 web engine.
> > I have a wip but working [package here](https://codeberg.org/nuko/walkure/src/commit/36af1fbf5f08e2c20e1c63f51a692daad82ce154/nix/packages/stremio-linux-shell.nix) in my personal config, if that's of use to anybody.
> 
> Hi. I've tried using your package but im getting the following error
> 
> ```
> 2025-09-05T00:31:49.526354Z  INFO xkbcommon_dl: Failed loading `libxkbcommon-x11.so`. Error: CantOpen(DlOpen { desc: "libxkbcommon-x11.so: cannot open shared object file: No such file or directory" })    
> ```

You can fix it by adding `libxkbcommon` to the following line like so: `--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libappindicator libxkbcommon ]} \`. This will allow it to work normally. You will also need to add it to the top of the package's .nix file as well.
