From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deezer-desktop: init at 7.1.100
Date: Wed, 18 Feb 2026 21:15:48 +0000
Message-ID: <488329.r3822284407@nixpkgs.nixlore.dev>
In-Reply-To: <488329@nixpkgs.nixlore.dev>
References: <488329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488329#pullrequestreview-3822284407
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello, I am someone working on Electron packaging within Nixpkgs. I have some PRs open for automating some of this. But basically:

1. Most of your buildInputs can be removed
2. Just write something like `cp resources{,.pak} "$out/share/deezer-desktop"`
3. Then have Nixpkgs Electron call it. Something like:

```bash
makeWrapper "${lib.getExe electron}" "$out/bin/deezer-desktop" \
  --inherit-argv0 \
  --add-flag "$out/share/deezer-desktop/resources/app.asar" \
  --set-default ELECTRON_FORCE_IS_PACKAGED 1
```
then still copy the desktop file and icons as appropriate. 

This means that your application will receive Electron security patches when the occur, not just whenever this package updates. It is then likely you won't need most or all your `buildInputs`.
