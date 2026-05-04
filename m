From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add to lib a helper function for composing / chaining overlays
Date: Mon, 04 May 2026 18:46:20 +0000
Message-ID: <516604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516604
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more a PR-like issue, but I have actually no idea where such function would be correct to be added, so I want to open an issue about it first.

This is the function code I want to add:
```nix
# for formality: licensed under Unlicense, https://choosealicense.com/licenses/unlicense/
{
  chainOverlays =
    overlays: final: prev:
    builtins.foldl' (acc: elem: acc // elem final acc) prev overlays;
}
```

I want this function to be added because it took some time for me to figure that out, and because I think it is useful e.g. when publishing overlays via flakes. I esp. use it there to merge individual patching overlays of mine together so I can use them easier in other parts of my code. So I do not need to refer them one by one repeatedly, nor do I need to refer to them as a list at all those places.

When someone, esp. from the Nixpkgs maintainers, but not exclusively, knows a good place & wants to open a PR, feel free to do that. This code is not really worth it & I do not feel the need for a proper contribution on this one.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516604
