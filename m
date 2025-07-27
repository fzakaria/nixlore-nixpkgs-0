From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip: stripRoot = false still strips root
Date: Sun, 27 Jul 2025 15:00:51 +0000
Message-ID: <428567.c3124477071@nixpkgs.nixlore.dev>
In-Reply-To: <428567@nixpkgs.nixlore.dev>
References: <428567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428567#issuecomment-3124477071
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a bug, you are re-using the same hash, [read this](https://ryantm.github.io/nixpkgs/builders/fetchers/#chap-pkgs-fetchers-caveats).

```
nix-repl> builtins.readDir (pkgs.fetchzip {stripRoot = false; url = "https://github.com/Brainicism/bgutil-ytdlp-pot-provider/releases/download/1.1.0/bgutil-ytdlp-pot-provider.zip"; hash = "sha256-9PErBYSViEiIcfw2g3ZfiObPMM8tgOsH3Ue0zwlBYBQ=";})
{ yt_dlp_plugins = "directory"; }
```
