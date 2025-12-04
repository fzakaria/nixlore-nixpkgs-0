From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD: FreeCAD 1.0.2 crashes when opening any file dialog
Date: Thu, 04 Dec 2025 12:43:58 +0000
Message-ID: <467783.c3612078998@nixpkgs.nixlore.dev>
In-Reply-To: <467783@nixpkgs.nixlore.dev>
References: <467783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-3612078998
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try the following:
```nix
(freecad.overrideAttrs (old: {
  nativeBuildInputs = old.nativeBuildInputs or [] ++ [ wrapGAppsHook3 ];
  dontWrapGApps = true;
  qtWrapperArgs = old.qtWrapperArgs or [] ++ [ "\${gappsWrapperArgs[@]}" ];
}))
```

If that works, then that is basically the proper fix and we should do this in nixpkgs.
I am aware this will cause a recompile and take a while, but considering i can't reproduce the issue on my local machine (not gnome!), i would really appreciate knowing whether this fixes the underlying issue.
