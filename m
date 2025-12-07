From: "blhoward2" <blhoward2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD: FreeCAD 1.0.2 crashes when opening any file dialog
Date: Sun, 07 Dec 2025 00:01:21 +0000
Message-ID: <467783.c3621386512@nixpkgs.nixlore.dev>
In-Reply-To: <467783@nixpkgs.nixlore.dev>
References: <467783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-3621386512
X-GitHub-Login: blhoward2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suspect that this is the issue in the prior one shared: `dontWrapGApps = true;`
> 
> No, we wrap freecad as a qt app, `++ [ "\${gappsWrapperArgs[@]}" ];` was intended to add that flag. [@jyap808](https://github.com/jyap808) however wrote `"\${prev.gappsWrapperArgs[@]}"` which obviously won't apply.
> 
> Not setting `dontWrapGApps = true` causes double wrapping, which technically works but is unnecessary overhead.
> 
> (Note the escape in `"\${"`)

I had some time so I tried it. I can confirm that this **does not** work:

```
  environment.systemPackages = [
    (pkgs.freecad.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [ pkgs.wrapGAppsHook3 ];
      dontWrapGApps = true;
      qtWrapperArgs = old.qtWrapperArgs or [ ] ++ [ "\${gappsWrapperArgs[@]}" ];
    }))
  ];
```
