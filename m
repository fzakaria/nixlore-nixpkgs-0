From: "infectiious" <infectiious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enpass: Updater fix.
Date: Mon, 11 May 2026 03:13:26 +0000
Message-ID: <508183.c4417284262@nixpkgs.nixlore.dev>
In-Reply-To: <508183@nixpkgs.nixlore.dev>
References: <508183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508183#issuecomment-4417284262
X-GitHub-Login: infectiious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this was working via `nix-shell -A enpass.refresh.update` but evidently not when I revisited.

I have made further adjustments now 
 - Adjusted package.nix to use the real filesystem path instead of the nix store. 
 - Adjusted update_script.py to skip non-PEP 440 versions - causing 'Invalid version: '5.6.3-1beta' as an example.

---

```
nix-shell -A enpass.refresh.update
DEBUG:root:Path to version file: /nixpkgs/pkgs/by-name/en/enpass/data.json
INFO:root:Current Version for amd64 is 6.11.13.1957
DEBUG:urllib3.connectionpool:Starting new HTTPS connection (1): apt.enpass.io:443
DEBUG:urllib3.connectionpool:https://apt.enpass.io:443 "GET /dists/stable/main/binary-amd64/Packages.gz HTTP/1.1" 200 4121
INFO:root:Current Version for i386 is 5.6.9
DEBUG:urllib3.connectionpool:Starting new HTTPS connection (1): apt.enpass.io:443
DEBUG:urllib3.connectionpool:https://apt.enpass.io:443 "GET /dists/stable/main/binary-i386/Packages.gz HTTP/1.1" 200 1296
INFO:root:#### No update found ####
```
