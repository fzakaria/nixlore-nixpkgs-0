From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl: Not using /etc/
Date: Fri, 19 Dec 2025 22:09:02 +0000
Message-ID: <472492.c3676816404@nixpkgs.nixlore.dev>
In-Reply-To: <472492@nixpkgs.nixlore.dev>
References: <472492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472492#issuecomment-3676816404
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried this yet, but it might be easier to do something like

```nix
system.replaceDependencies.replacements = [ {oldDependency = pkgs.openssl; newDependency = pkgs.openssl.override { conf = ./your.conf; } } ];
```

https://search.nixos.org/options?channel=unstable&query=replaceDependencies
