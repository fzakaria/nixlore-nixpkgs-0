From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Symlinked elements.ini to prevent crash when VESTA binary is called
Date: Mon, 22 Jun 2026 11:51:28 +0000
Message-ID: <534201.c4767944326@nixpkgs.nixlore.dev>
In-Reply-To: <534201@nixpkgs.nixlore.dev>
References: <534201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534201#issuecomment-4767944326
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I reproduced it just now. However, you patch does not fix the problem because it still crashes because it cannot find `spgro.dat`. Besides, putting unexecutable things in `$out/bin` is unconventional. The correct way to fix should be to use `makeWrapper`.

```shell
makeWrapper $out/lib/VESTA/VESTA $out/bin/VESTA
```
