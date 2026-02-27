From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix without AWS support
Date: Fri, 27 Feb 2026 18:28:31 +0000
Message-ID: <494268.c3974405142@nixpkgs.nixlore.dev>
In-Reply-To: <494268@nixpkgs.nixlore.dev>
References: <494268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494268#issuecomment-3974405142
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xokdvium thanks! Working:
```
  nixpkgs.overlays = [
    (self: super: {
      nix = super.nix.overrideScope (finalScope: prevScope: { nix-store = prevScope.nix-store.override { withAWS = false; }; });
    })
  ];
```
