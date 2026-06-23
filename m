From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shotcut: Fails to launch
Date: Tue, 23 Jun 2026 07:56:15 +0000
Message-ID: <533958.c4776975601@nixpkgs.nixlore.dev>
In-Reply-To: <533958@nixpkgs.nixlore.dev>
References: <533958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533958#issuecomment-4776975601
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, well, that's interesting. `gflags` is linked two ways, which, actually, looking back, I missed that gflag in the core dump. This means something from your closure/environment is leaking it in. You can use the Flatpak; it has its own environment. But if you want to see, you can do a `nix-tree /run/current-system`, press `/`, and search for `gflag` to see what it is being pulled from.
