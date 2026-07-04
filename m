From: "yodaldevoid" <yodaldevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1 fix sheetmetal workbench addon
Date: Sat, 04 Jul 2026 03:00:57 +0000
Message-ID: <508506.c4880425422@nixpkgs.nixlore.dev>
In-Reply-To: <508506@nixpkgs.nixlore.dev>
References: <508506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508506#issuecomment-4880425422
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround for this is to use the `customize` function of the `freecad` package.

```nix
freecad-customized = freecad.customize {
  pythons = [
    (ppkgs: [
      ppkgs.networkx
    ])
  ];
};
```

The `sheetmetal` addon can also be added this way, though FreeCAD partially acts like it isn't installed.
