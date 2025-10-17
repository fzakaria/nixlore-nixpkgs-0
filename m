From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-latest-bin-unwrapped: 143.0.1 -> 144.0
Date: Fri, 17 Oct 2025 17:09:34 +0000
Message-ID: <452561.c3416394432@nixpkgs.nixlore.dev>
In-Reply-To: <452561@nixpkgs.nixlore.dev>
References: <452561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452561#issuecomment-3416394432
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec  Darwin is not supported until #449760 is merged.

We declare `platforms` as `i686-linux` and `x86_64-linux`, but checking platform is somehow preceded by other errors.

https://github.com/r-ryantm/nixpkgs/blob/9882d8f1bf56c6436236de4ee4481e53efbb7149/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix#L138

https://github.com/r-ryantm/nixpkgs/blob/9882d8f1bf56c6436236de4ee4481e53efbb7149/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix#L35-L37

While this is not an ideal error message, fixing this would require to analyze the lazy evaluation of Nix language, so I'd like to wait #449760.
