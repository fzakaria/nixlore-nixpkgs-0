From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Fri, 26 Sep 2025 17:53:57 +0000
Message-ID: <445407.rc2383096645@nixpkgs.nixlore.dev>
In-Reply-To: <445407.patch.8dfe5d494eb0@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev> <445407.patch.8dfe5d494eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#discussion_r2383096645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata/update.sh b/pkgs/by-name/ka/kanata/update.sh
> @@ -0,0 +1,8 @@
> +NEW_VERSION="$(curl --silent https://api.github.com/repos/jtroo/kanata/releases/latest | jq '.tag_name | ltrimstr("v")' --raw-output)"

```
#!/usr/bin/env bash
NEW_VERSION="$(curl --silent https://api.github.com/repos/jtroo/kanata/releases/latest | jq '.tag_name | ltrimstr("v")' --raw-output)"
```
In addition this should also take a GITHUB_TOKEN as some users (like me) are usually in networks where the github api rate limit is already used up.
