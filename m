From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: 3.5.14 -> 3.6.6, update script and new maintainer
Date: Sat, 22 Nov 2025 18:18:18 +0000
Message-ID: <457938.c3566943125@nixpkgs.nixlore.dev>
In-Reply-To: <457938@nixpkgs.nixlore.dev>
References: <457938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457938#issuecomment-3566943125
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's indeed the hash of the zip file:

```bash
$ nix store prefetch-file "https://iterm2.com/downloads/stable/iTerm2-3_6_6.zip"
Downloaded 'https://iterm2.com/downloads/stable/iTerm2-3_6_6.zip' to '/nix/store/i97rs3z2h7yavppr9nbmscvzkip2ljyn-iTerm2-3_6_6.zip' (hash 'sha256-aCk9id3yFAQHh5plG0LZ0F4S9AP2ljPsY1qWop2QtPM=').
```

But the output hash of `fetchzip` refers to the unzipped files, so I don't see how it could be identical. Did someone actually build the derivation on Darwin?
