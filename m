From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: don't accidentally package electron-dist into .asar file
Date: Mon, 25 May 2026 11:45:52 +0000
Message-ID: <523841.c4533994556@nixpkgs.nixlore.dev>
In-Reply-To: <523841@nixpkgs.nixlore.dev>
References: <523841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523841#issuecomment-4533994556
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **(reviewing only `mqtt-explorer`)**
> 
> The change itself is sensible and `mqtt-explorer` builds and runs without issues, though iirc the `app.asar` spec doesn't include `electron-dist` to begin with
> 
> ```shell
> $ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:TomaSajt/nixpkgs/8f4981760426905d3d3b3d21e2c091b224732f49#mqtt-explorer
> $ asar list result/share/mqtt-explorer/app/resources/app.asar | grep -i "electron-dist" || echo "no electron-dist!"
> no electron-dist!
> ```

You're using the a revision after my fix. Go to master, and run it there, and you will see that electron-dist is present there.
