From: "martsa1" <martsa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_notion-app_7.25.1_=E2=86=92_7.44.0?=
Date: Tue, 01 Dec 2026 12:55:45 +0000
Message-ID: <594024.c7311852686@nixpkgs.nixlore.dev>
In-Reply-To: <594024@nixpkgs.nixlore.dev>
References: <594024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594024#issuecomment-7311852686
X-GitHub-Login: martsa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the moment can be worked around with something like this in your local overlay I believe:
```nix
        notion-app = prev.notion-app.overrideAttrs (finalAttrs: _: {
          version = "7.46.0";
          src = prev.fetchurl {
            url = "https://desktop-release.notion-static.com/Notion-arm64-${finalAttrs.version}.zip";
            hash = "sha512-SdiKgVhJnvynx6eu6vSBAWY8Pi1TSOL8AsKUlEC6VtlmGha4ZRaTQC+oo59kWk3i9caZsLnDYRyzFz1Yr6yTPg==";
          };
        });
```
