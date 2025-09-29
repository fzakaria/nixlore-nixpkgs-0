From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: `withAddons` causes spurious config update warnings
Date: Mon, 29 Sep 2025 15:54:25 +0000
Message-ID: <447179.c3347800883@nixpkgs.nixlore.dev>
In-Reply-To: <447179@nixpkgs.nixlore.dev>
References: <447179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447179#issuecomment-3347800883
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd have to see the contents of the json file, but if you're using https://github.com/AnKing-VIP/AnkiRecolor/blob/main/src/addon/themes/(dark)%20Catppuccin%20Mocha.json then the problem is this:

```json
"version": {
    "major": 3,
    "minor": 0
}
```

Re-color includes it's version number in its config file as a way of keeping track of if something needs to get migrated after a change in an update.  The version of re-color in nixpkgs is `3.1`, so you want:

```json
"version": {
    "major": 3,
    "minor": 1
}
```

My guess is that if you look at the details of the warning when opening Anki, you'll see that re-color is trying to do just that.
