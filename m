From: "zorrobert" <zorrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: fix ignorePatterns error
Date: Thu, 05 Mar 2026 19:49:32 +0000
Message-ID: <496885.rc2891931293@nixpkgs.nixlore.dev>
In-Reply-To: <496885.patch.977753c5f1e0@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev> <496885.patch.977753c5f1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885#discussion_r2891931293
X-GitHub-Login: zorrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix

Thanks for the fix and PR! 
During testing, I found that this section also needs the IDs escaped. I used the folder ID "test1 test2" and the init service tried to remove the folders "test1" and "test2":
```
merge-syncthing-config[1863719]: Deleting stale device: test1
merge-syncthing-config[1863719]: Deleting stale device: test2
```
Escaping the list of IDs here is more difficult, I wasn't really able to get it working.
