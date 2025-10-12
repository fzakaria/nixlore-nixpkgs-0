From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uv: 0.8.23 -> 0.9.0
Date: Sun, 12 Oct 2025 05:10:41 +0000
Message-ID: <449568.c3393939651@nixpkgs.nixlore.dev>
In-Reply-To: <449568@nixpkgs.nixlore.dev>
References: <449568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449568#issuecomment-3393939651
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 7f562f1d546b5b221445f9f959822dba482c4f2f `uv: 0.8.24 -> 0.9.0` broke `python3Packages.cryptography` in `staging` as:
```
$ nix build --no-link -f. python3Packages.cryptography -j1 -L
...
python3.13-cryptography-vectors> ERROR Missing dependencies:
python3.13-cryptography-vectors>        uv_build<0.9.0,>=0.7.19
```
