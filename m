From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Thu, 08 Oct 2026 06:13:01 +0000
Message-ID: <563623.c6053620486@nixpkgs.nixlore.dev>
In-Reply-To: <563623@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#issuecomment-6053620486
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that reproducibility is broken :(

```
nixpkgs on  HEAD (9f9ddb4) 
❯ nix build .#ghidra --rebuild                  
error: derivation '/nix/store/zm6g2vsy6h2as9v57yndc18b8yy0vr0f-ghidra-12.1.4.drv' may not be deterministic: output "/nix/store/h8c0z31nabjzijq65zndvlcdqzns3bxh-ghidra-12.1.4" differs
```

I think we might want to pull that issue out into another PR like @roblabla suggested. I have rebuilt it with the new `nix build` command and the older `nix-store --realise --check` both result in differences. I haven't dug in too much to investigate but it is probably another timestamp somewhere.

Edit:
The `modtime` field in the `zip` headers of the `jar` files appears to be changing between rebuilds.
