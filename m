From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams-for-linux: Appears as electron after launch
Date: Wed, 22 Apr 2026 16:05:21 +0000
Message-ID: <512444.c4297871416@nixpkgs.nixlore.dev>
In-Reply-To: <512444@nixpkgs.nixlore.dev>
References: <512444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512444#issuecomment-4297871416
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I forgot to try and upstream the change... i have a local patch i use 

```nix
      home.packages = [
        (pkgsMaster.teams-for-linux.overrideAttrs (old: {
          # NOTE: Fix electron app_id
          postPatch = (old.postPatch or "") + ''
                    substituteInPlace package.json \
                      --replace-fail '"name": "teams-for-linux",' '"desktopName": "teams-for-linux.desktop",
            "name": "teams-for-linux",'
          '';
        }))
      ];
```
