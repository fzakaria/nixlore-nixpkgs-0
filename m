From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.75.1 -> 2.76.0
Date: Wed, 23 Jul 2025 07:15:51 +0000
Message-ID: <426374.c3106189473@nixpkgs.nixlore.dev>
In-Reply-To: <426374@nixpkgs.nixlore.dev>
References: <426374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426374#issuecomment-3106189473
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible workaround:
```nix
gh.overrideAttrs (oa: {
  env.CGO_ENABLED = 0;
  patches = (oa.patches or []) ++ [
    (fetchpatch {
      name = "Bump-Go-to-1.24.5.patch";
      url = "https://github.com/cli/cli/commit/228fbe31dc231d089bc3383bf80bb7904a11954f.patch?full_index=1";
      hash = "sha256-EJDDMO12jee0lfgIXwExvbV4SCZwZIkR5SK+grlKHIw=";
      revert = true;
    })
  ];
})
```
