From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.callHackageDirect: add optional candidate attribute
Date: Thu, 18 Sep 2025 18:26:05 +0000
Message-ID: <444084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444084
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hackage repository is append only so a package published once stays there forever.
It is not good for debugging, because repo space quickly gets cluttered.

There is a workaround feature as a release candidate, but its URL is different for a candidate.
PR adds optional boolean flag to alter the URL to download a release candidate instead.

```nix
      "attoparsec-isotropic" = hfinal.callHackageDirect
        { pkg = "attoparsec-isotropic";
          ver = "0.14.6";
          candidate = true;
          sha256 = "sha256-Q0dSfzneZ0POHGQuIFQa7Qrlv+lNsoakJm7PpcJDNsA=";
        } {};
``` 

- Built on platform:
  - [x ] x86_64-linux


Let me mention @maralorn here as a recent merger of another callHackageDirect related PR (https://github.com/NixOS/nixpkgs/pull/284490)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/444084
base-commit: fffba4911c7d70c258dd7008741a97074b841f4f
