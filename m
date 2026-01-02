From: "rredwiz" <rredwiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hatsune miku windows linux cursors
Date: Fri, 02 Jan 2026 10:36:31 +0000
Message-ID: <470876.c3705053501@nixpkgs.nixlore.dev>
In-Reply-To: <470876@nixpkgs.nixlore.dev>
References: <470876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470876#issuecomment-3705053501
X-GitHub-Login: rredwiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just noticed this stale-ish PR after packaging this myself locally. I can affirm that this cursor set is working well on my system x86_64-linux (NixOS Unstable with Hyprland).

In my own config, I implemented the `fetchFromGitHub` suggested by @Prince213 which solves the tarball. Here's what it looks like:

```nix
src = fetchFromGitHub {
  owner = "supermariofps";
  repo = "hatsune-miku-windows-linux-cursors";
  rev = "471ff88156e9a3dc8542d23e8cae4e1c9de6e732";
  hash = "sha256-HCHo4GwWLvjjnKWNiHb156Z+NQqliqLX1T1qNxMEMfE=";
};

installPhase = ''
  install -dm 0755 $out/share/icons
  cp -pr miku-cursor-linux $out/share/icons/hatsune-miku-cursor
'';
```

I'd also like to point out that the README [(from the cursor repo)](https://github.com/supermariofps/hatsune-miku-windows-linux-cursors) lacks a formal license but clearly encourages downloading, so I believe `lib.licenses.unfreeRedistributable` should work fine for the license:

```nix
meta = {
    # removed the "."
    description = "Hatsune Miku cursor theme";
    ...
    license = lib.licenses.unfreeRedistributable;
    ...
  };
```
