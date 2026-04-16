From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscodium: vscodium.vscodeVersion should be set to latestUpstream
Date: Thu, 16 Apr 2026 20:20:47 +0000
Message-ID: <510692.rc3096141141@nixpkgs.nixlore.dev>
In-Reply-To: <510692.patch.f0219ddf6b82@nixpkgs.nixlore.dev>
References: <510692@nixpkgs.nixlore.dev> <510692.patch.f0219ddf6b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510692#discussion_r3096141141
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscodium.sh b/pkgs/applications/editors/vscode/update-vscodium.sh
> @@ -5,9 +5,11 @@ set -eou pipefail
>  
>  latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/VSCodium/vscodium/releases/latest | jq -r ".tag_name")
>  currentVersion=$(nix-instantiate --eval -E "with import ./. {}; vscodium.version or (lib.getVersion vscodium)" | tr -d '"')
> +latestUpstream=$(curl -sL https://raw.githubusercontent.com/VSCodium/vscodium/refs/tags/$latestVersion/upstream/stable.json | jq -r ".tag")

```suggestion
latestUpstream=$(curl -sL "https://raw.githubusercontent.com/VSCodium/vscodium/refs/tags/$latestVersion/upstream/stable.json" | jq -r ".tag")
```

So we don’t propagate data we just pulled off the internet into arbitrary `curl` command arguments.
