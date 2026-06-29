From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus-spawn: init at 0.2.7
Date: Mon, 29 Jun 2026 12:02:48 +0000
Message-ID: <532955.rc3491528462@nixpkgs.nixlore.dev>
In-Reply-To: <532955.patch.0037a21101ec@nixpkgs.nixlore.dev>
References: <532955@nixpkgs.nixlore.dev> <532955.patch.0037a21101ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532955#discussion_r3491528462
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus-spawn/update.sh b/pkgs/by-name/in/incus-spawn/update.sh

Consider using `update-source-version` from `common-updater-scripts` instead of custom hash fetching and text replacing: 

```bash
# after `curl` to get the latest $VERSION
for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
  update-source-version incus-spawn "$VERSION" --ignore-same-version --source-key="sources.$platform"
done
```
Consider also moving `srcs` under `passthru` in the derivation for this.

See packages like [`bun`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/bu/bun/package.nix#L99-L117) and [`proton-pass-cli`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/proton-pass-cli/package.nix#L75-L92) for examples
