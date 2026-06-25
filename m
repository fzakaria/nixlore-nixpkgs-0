From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 8.2.3-unstable-2025-10-14 -> 8.3.1
Date: Thu, 25 Jun 2026 18:19:46 +0000
Message-ID: <487558.c4802845906@nixpkgs.nixlore.dev>
In-Reply-To: <487558@nixpkgs.nixlore.dev>
References: <487558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487558#issuecomment-4802845906
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thatoo I put this together for my personal system and it builds and runs tribler on 26.05: https://github.com/JollyDevelopment/nixpkgs/blob/jollydev/tribler-v8p4p3/pkgs/by-name/tr/tribler/package.nix

that file is in my nixpkgs fork, but for my personal flake I just have it in a file and then build it directly with callPackage:

```
    environment.systemPackages = 
        (with pkgs; [
          ...
         ( callPackage ./tribler_package/tribler.nix { } );
         ....
```

That particular set up has a lot of the dependencies injected directly, rather than pulled from nixpkgs. Specifically its the Tribler version of `pyipv8` and an updated `ipv8-rust-tunnels` which by rights should be their own packages. I just wanted it to work for me locally, other wise it would be better to split those up into their own package updates.

---

@mkg20001 , @mlaradji , @xvapx - feel free to adapt it for the 'real' package if it helps.
