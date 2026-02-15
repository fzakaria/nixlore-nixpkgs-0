From: "GustawXYZ" <GustawXYZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brush-splat: Crashes on launch
Date: Sun, 15 Feb 2026 01:25:55 +0000
Message-ID: <490540.c3902982972@nixpkgs.nixlore.dev>
In-Reply-To: <490540@nixpkgs.nixlore.dev>
References: <490540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490540#issuecomment-3902982972
X-GitHub-Login: GustawXYZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This override looks to mitigate this issue:
```
(brush-splat.overrideAttrs (oldAttrs: {
      buildInputs =
        oldAttrs.buildInputs
        ++ (with xorg; [
          libX11
          libXcursor
          libXi
          libXrandr
        ]);
    }))
```
