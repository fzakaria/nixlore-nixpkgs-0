From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.waste_collection_schedule: jumomind fix encoding
Date: Mon, 16 Feb 2026 22:00:07 +0000
Message-ID: <491008.c3910674345@nixpkgs.nixlore.dev>
In-Reply-To: <491008@nixpkgs.nixlore.dev>
References: <491008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491008#issuecomment-3910674345
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! I can see this fixes the Jumomind brotli decoding issue on Python 3.13 upstream [mampfes/hacs_waste_collection_schedule#5337](https://github.com/mampfes/hacs_waste_collection_schedule/pull/5337).

I'd rather not cherry-pick individual fixes from upstream master into nixpkgs. There are [a lot of changes](https://github.com/mampfes/hacs_waste_collection_schedule/compare/2.11.0...master) since 2.11.0 and it gets hard to manage which patches are in and which aren't.

In the meantime, could you apply this in your own NixOS config as an overlay?

```nix
home-assistant-custom-components.waste_collection_schedule =
  home-assistant-custom-components.waste_collection_schedule.overrideAttrs (old: {
    patches = (old.patches or []) ++ [
      (fetchpatch {
        url = "https://github.com/mampfes/hacs_waste_collection_schedule/commit/f5eb6f44ab40a1a14280ceb903f68195afb367d4.patch";
        hash = "sha256-PmUb5MJpz6TttgUKeMZUmsD6ZQMO8+MVNI5pjQQYOQI=";
      })
    ];
  });
```

I'll update the package once upstream cuts a new release.

Also, the `pymupdf` addition seems unrelated to the encoding fix. Is that intentional?
