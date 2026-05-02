From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Considering other JS runtimes for yt-dlp
Date: Sat, 02 May 2026 18:12:14 +0000
Message-ID: <515927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515927
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

although deno is recommended by the upstream maybe we can make better choices here.
deno is written in rust and vendors pretty much everything,
node uses shared libs like it should
bun seems to vendor everything too, but is smaller for some reason

```
› dua /nix/store/2bslrww4ch7my47xxwabj1qy4acq4720-nodejs-slim-24.14.1/        
  48.00 KiB share
  13.68 MiB include
  68.34 MiB bin
  82.07 MiB total

› dua  /nix/store/nnbajaiia8sdm1w4s4b7mlj0d9nspqg9-deno-2.7.13/               
 428.00 KiB lib
 924.00 KiB share
 146.33 MiB bin
 147.65 MiB total

› dua /nix/store/vmhlm86h4c9gxzrczqd91hwfz2kkfn25-bun-1.3.11/                
  64.00 KiB share
  94.70 MiB bin
  94.77 MiB total
```

quickjs is about 8 times slower to download a vid from what I see so is not an option.

In my opinion node is a better choice here, it depends on some common libraries that can be shared.
also as I see now size of the node bundle maybe can be improved too as they have this:
   7.34 MiB simdjson.h
....

realistically at yt-dlp they don't need a js runtime at all, only a js engine, but they don't offer such option...

I know nixos users already accustomed to cope with insane store sizes... but we can do better here.

@SuperSandro2000 

Their support "priority" currently:
> Supported runtimes are (in order of priority, from highest to lowest): deno, node, quickjs, bun. Only "deno" is enabled by default. 

...I guess this is a question to the upstream too, I will ask that to see what they think about "enabling" node by default too in addition to deno, their main reasoning was because deno has "sandboxing" from what I can see but that is a very very bad reasoning as deno "sandboxing" aka permissions model a security theatre anyway and node has permissions model too...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515927
