From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "tiled: 1.11.2 -> 1.11.90", disable auto update
Date: Thu, 14 Aug 2025 22:01:11 +0000
Message-ID: <433572.c3189980675@nixpkgs.nixlore.dev>
In-Reply-To: <433572@nixpkgs.nixlore.dev>
References: <433572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433572#issuecomment-3189980675
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can use the latest release
```nix
        passthru.updateScript = writeScript "update-tiled" ''
          #!/usr/bin/env nix-shell
          #!nix-shell -i bash -p curl jq gnused nix-update
          latestVersion=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/mapeditor/tiled/releases/latest | jq --raw-output .tag_name | sed 's/^v//')
          nix-update tiled --version "$latestVersion"
        '';
```
