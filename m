From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: symlink binary in Darwin for mainProgram
Date: Thu, 12 Nov 2026 22:27:51 +0000
Message-ID: <587335.r5882985173@nixpkgs.nixlore.dev>
In-Reply-To: <587335@nixpkgs.nixlore.dev>
References: <587335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587335#pullrequestreview-5882985173
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, making `nix run nixpkgs#klayout` work on darwin is a good idea.

Could you drop the `klayout.app` -> `KLayout.app` rename though? The bundle is built as `klayout.app` (`TARGET = klayout` in `src/klayout_main/klayout_main/klayout_main.pro`), so `mv $out/lib/KLayout.app ...` only works because the store volume is usually case-insensitive, and it would fail on a case-sensitive one. It would also move the app for existing users without much benefit.

Something like this should be enough:

```nix
mkdir -p $out/Applications $out/bin
mv $out/lib/klayout.app $out/Applications/
ln -s $out/Applications/klayout.app/Contents/MacOS/klayout $out/bin/klayout
```

with `preFixup` left as it is.
