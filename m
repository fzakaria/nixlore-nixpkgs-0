From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: refactor package definitions #3
Date: Sun, 10 Aug 2025 16:33:16 +0000
Message-ID: <432530.c3172753748@nixpkgs.nixlore.dev>
In-Reply-To: <432530@nixpkgs.nixlore.dev>
References: <432530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432530#issuecomment-3172753748
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is very important to note that by moving the override logic to `pkgs/by-name`, you are messing up the `.override` interface of the pacakges!
This is mainly why this hasn't been done earlier!

With the changes in this PR you won't be able to do `_86Box-with-roms.override { alsa-lib = something-else; }` because the new `.override` interface now only accepts the base package.
So you'd have to do something like this: `_86Box-with-roms.override { _86Box = _86Box.override { alsa-lib = something-else; }; }` which is pretty unergonomic and confusing.
