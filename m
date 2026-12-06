From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Sun, 06 Dec 2026 15:16:28 +0000
Message-ID: <596128.c7459708989@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7459708989
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I would just tell users to use an overlay for this. This should do the trick:

```nix
nixpkgs.overlays = [
  (final: prev: {
    age = prev.age.overrideAttrs (attrs: {
      version = "1.3.2";
      src = attrs.src.overrideAttrs {
        outputHash = "sha256-A1VUzovKWxwelSc9/xofBwTfbRil9t75fRavb5p2JlA=";
      };
    });
  })
];
```

In case `age-plugin-tpm` takes longer to fix we can still think about adding a temporary `age_1_3` to stable if needed, but I would really like to avoid that.

I think this is overall the simplest solution for everyone.
