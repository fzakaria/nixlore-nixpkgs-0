From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: wrap app binary into bin on darwin
Date: Wed, 11 Feb 2026 13:25:58 +0000
Message-ID: <489379.c3884435718@nixpkgs.nixlore.dev>
In-Reply-To: <489379@nixpkgs.nixlore.dev>
References: <489379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489379#issuecomment-3884435718
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't I understand, isn't `bin/nheko` already a (binary) wrapper? Why is another wrapper needed?

Before this pull request, there is no `$out/bin/nheko` in the output on darwin,

```
result
└── Applications
    └── nheko.app
        └── Contents
            ├── Info.plist
            ├── MacOS
            │   ├── .nheko-wrapped
            │   └── nheko
            └── Resources
                └── nheko.icns
```

So we need to add a symlink (or wrapper) manually.

On darwin, executing via a symlink `$out/bin/nheko -> $out/Applications/nheko.app/Contents/MacOS/nheko`and running directly from the app bundle can sometimes behave differently (see https://github.com/NixOS/nixpkgs/pull/489364).

Here we use a binary wrapper to `exec` the binary inside the bundle to avoid such potential issues.
