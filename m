From: "toastedcrumpets" <toastedcrumpets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1 fix sheetmetal workbench addon
Date: Mon, 15 Jun 2026 07:59:21 +0000
Message-ID: <508506.c4705775888@nixpkgs.nixlore.dev>
In-Reply-To: <508506@nixpkgs.nixlore.dev>
References: <508506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508506#issuecomment-4705775888
X-GitHub-Login: toastedcrumpets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, indeed this is a requirement for freecad's standard packages. I work around this with an overrideAttrs but it means I can't use cached Freecad builds.
```bash
            (freecad-wayland.overrideAttrs (oldAttrs: {
              propagatedBuildInputs = oldAttrs.propagatedBuildInputs or [] ++ [
                python3Packages.networkx
              ];
            }))
```
Would be great to see this merged!
