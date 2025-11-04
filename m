From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk23: EOL
Date: Tue, 04 Nov 2025 15:04:11 +0000
Message-ID: <446395.c3486441008@nixpkgs.nixlore.dev>
In-Reply-To: <446395@nixpkgs.nixlore.dev>
References: <446395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446395#issuecomment-3486441008
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry, I wasn't clear. I meant the default `jdk` with JavaFX. You can see the breakage with:

```
nix build --impure --expr 'with builtins.getFlake "'$PWD'"; with legacyPackages.${builtins.currentSystem}; jdk.override { enableJavaFX = true; }'
```

Which happened to me with `davmail.override { preferZulu = false; }` when I tried to update my system.
