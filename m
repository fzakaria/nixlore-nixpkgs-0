From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs makes `lint-absolute-path-literals = fatal` unusable
Date: Thu, 23 Jul 2026 19:18:12 +0000
Message-ID: <544986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544986
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are at least two places in Nixpkgs that use an absolute path literals, making it impossible to set `lint-absolute-path-literals` to `fatal` anywhere downstream (e.g., most flakes).

```
warning: absolute path literals are not portable. Consider replacing path literal '/.' by a string, relative path, or parameter (lint-absolute-path-literals)
         at «github:NixOS/nixpkgs/d035ba30f4497b5f4a6300403305a57d7fb1d556?narHash=sha256-HiciiJCMadgYK4u4oA0U04EkrWekzSVKTakJahDjzKY%3D»/lib/types.nix:731:17:
            730|               else
            731|                 /. + builtins.unsafeDiscardStringContext x
               |                 ^
            732|             );
warning: absolute path literals are not portable. Consider replacing path literal '/.' by a string, relative path, or parameter (lint-absolute-path-literals)
         at «github:NixOS/nixpkgs/d035ba30f4497b5f4a6300403305a57d7fb1d556?narHash=sha256-HiciiJCMadgYK4u4oA0U04EkrWekzSVKTakJahDjzKY%3D»/lib/path/default.nix:503:30:
            502|       # See also https://github.com/NixOS/nix/pull/6530#discussion_r1422843117
            503|       (deconstructed.root == /. && toString deconstructed.root == "/")
               |                              ^
            504|       "lib.path.hasStorePathPrefix: Argument has a filesystem root (${toString deconstructed.root}) that's not /, which is currently not supported.";
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544986
