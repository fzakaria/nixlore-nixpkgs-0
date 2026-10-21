From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: technitium-dns-server-library
Date: Wed, 21 Oct 2026 19:29:58 +0000
Message-ID: <576856.c6324704259@nixpkgs.nixlore.dev>
In-Reply-To: <576856@nixpkgs.nixlore.dev>
References: <576856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576856#issuecomment-6324704259
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably work as a temporary fix until the build is complete:

```
   services.technitium-dns-server.enable = true;
   services.technitium-dns-server.openFirewall = true;

  # drop once fixed in nixpkgs
  nixpkgs.overlays = [
    (final: prev: {
      technitium-dns-server-library = prev.technitium-dns-server-library.overrideAttrs (old: {
        src = old.src.override { tag = "dns-server-v${old.version}"; };
      });
    })
  ];
```
