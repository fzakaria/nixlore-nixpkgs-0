From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-config: fix build with libkscreen 6.8
Date: Sat, 24 Oct 2026 04:00:18 +0000
Message-ID: <577875.r5636735591@nixpkgs.nixlore.dev>
In-Reply-To: <577875@nixpkgs.nixlore.dev>
References: <577875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577875#pullrequestreview-5636735591
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

PR overlay:

```nix
nixpkgs.overlays = [
  (final: prev: {
    lxqt = prev.lxqt.overrideScope (
      sfinal: sprev: {
        lxqt-config =
          assert prev.lxqt.lxqt-config.version == "2.4.0";
          prev.lxqt.lxqt-config.overrideAttrs (old: {
            patches = [
              (prev.fetchpatch2 {
                name = "fix-kscreen-build.patch";
                url = "https://github.com/lxqt/lxqt-config/commit/8efdae223bbea13a653d66a1bca6004df77d7033.patch";
                hash = "sha256-VJ4uZme4j49VKIyr87NX9z0enJwVdoK1dpXsuIFQ5jo=";
              })
            ];
          });
      }
    );
];

```

Reviewed-by: anund <anund@users.noreply.github.com>
