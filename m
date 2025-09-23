From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.0.11 -> 0.0.12
Date: Tue, 23 Sep 2025 17:35:23 +0000
Message-ID: <444618.c3324951272@nixpkgs.nixlore.dev>
In-Reply-To: <444618@nixpkgs.nixlore.dev>
References: <444618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444618#issuecomment-3324951272
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another non-overlay way to install version `0.0.11`—for when this [hits unstable](https://nixpk.gs/pr-tracker.html?pr=444618) I suspect people will ask—is to add this to your `systemPackages` directly:

```nix
(builtins.getFlake "github:nixos/nixpkgs/00b45a3f5d9b568e361665f2820c5c81921b0b2a").legacyPackages.${pkgs.system}.qwen-code
```

(with https://github.com/NixOS/nixpkgs/commit/00b45a3f5d9b568e361665f2820c5c81921b0b2a being the merge commit of the update to `0.0.11`)
