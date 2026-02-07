From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sat, 07 Feb 2026 07:48:54 +0000
Message-ID: <486412.c3863889329@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-3863889329
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the following code was necessary to make the dependencies available to the buildPhase
```
  overrideModAttrs = {
    preBuild = ''
      wails build -tags webkit2_41 -o spotiflac
    '';
  };
```

building two times is necessary (?), this looks like a [Wails](https://github.com/wailsapp/wails) problem 

Take a look at satisfactorymodmanager
https://github.com/NixOS/nixpkgs/blob/e6eae2ee2110f3d31110d5c222cd395303343b08/pkgs/by-name/sa/satisfactorymodmanager/package.nix#L78-L82

https://github.com/NixOS/nixpkgs/blob/e6eae2ee2110f3d31110d5c222cd395303343b08/pkgs/by-name/sa/satisfactorymodmanager/package.nix#L88-L92
