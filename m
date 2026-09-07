From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 13:44:56 +0000
Message-ID: <559623.c5571555121@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5571555121
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the latest [error.log](https://github.com/user-attachments/files/31915886/error.log). The build almost finishes except for some macdeployqt issues during installPhase. Maybe it suffices to drop the macdeployqt bits and do something like this?

```nix
  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
    wrapQtApp "$out/audacity.app/Contents/MacOS/audacity"
  '';
```

Also, `$out/audacity.app` needs to be moved to `$out/Applications/`, as in `audacity_3`.
