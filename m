From: "blhoward2" <blhoward2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD: FreeCAD 1.0.2 crashes when opening any file dialog
Date: Sat, 06 Dec 2025 22:35:07 +0000
Message-ID: <467783.c3621306981@nixpkgs.nixlore.dev>
In-Reply-To: <467783@nixpkgs.nixlore.dev>
References: <467783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-3621306981
X-GitHub-Login: blhoward2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this fixes it:

```
environment.systemPackages = [
    (pkgs.freecad.overrideAttrs (old: {
      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.wrapGAppsHook3 ];
    }))
  ];
```

I suspect that this is the issue in the prior one shared: ```dontWrapGApps = true;```
