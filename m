From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] treewide: cleanup after `pythonOlder` n. 1: unused args
Date: Sat, 19 Jul 2025 09:22:46 +0000
Message-ID: <426616.patch.906d17699610@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616/commits/906d17699610453ab1871f6136e1eacf87a50c89
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaned up with
```sh
git diff --name-only staging | xargs -n 1 -P 0 deadnix -eq
```

Only files with `pythonOlder` removed selected by
```nix
git diff -G 'pythonOlder' --name-only | xargs git add
```

Manual interventions:
- top-level/python-packages.nix: Qt packages used `pythonOlder` in
  `callPackage` calls
---
[nixlore: this commit changes 3530 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/906d17699610453ab1871f6136e1eacf87a50c89.patch
