From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] winetricks: 20250102 -> 20260125
Date: Mon, 26 Jan 2026 23:44:51 +0000
Message-ID: <484159.c3802307089@nixpkgs.nixlore.dev>
In-Reply-To: <484159@nixpkgs.nixlore.dev>
References: <484159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484159#issuecomment-3802307089
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> alternatively can't we use unrar-free? winetricks itself recommends it: `sudo apt install 7zip aria2 binutils cabextract pkexec tor unrar-free unzip wine xdg-utils xz-utils zenity`

Yes, that's a good idea, we can use `unrar-free` as a runtime dependency instead.
However, the `unrar-free` package does not provide an `unrar` command (only `unrar-free`), which is what winetricks expects.

One possible solution to fix that is to patch winetricks so it uses `unrar-free` binary instead:

```nix
postPatch = ''
  substituteInPlace src/winetricks \
    --replace-fail 'command -v unrar' 'command -v unrar-free' \
    --replace-fail 'w_try unrar' 'w_try unrar-free'
'';
```
