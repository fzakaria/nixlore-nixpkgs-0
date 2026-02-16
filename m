From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcircuit: fails to start TK window properly
Date: Mon, 16 Feb 2026 19:51:52 +0000
Message-ID: <491122.c3910294245@nixpkgs.nixlore.dev>
In-Reply-To: <491122@nixpkgs.nixlore.dev>
References: <491122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491122#issuecomment-3910294245
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is a pretty coarse bisect but a sufficiently old enough version doesn't have the issue:

[nixos-22.11](https://github.com/NixOS/nixpkgs/blob/ea4c80b39be4c09702b0cb3b42eab59e2ba4f24b/pkgs/applications/science/electronics/xcircuit/default.nix) works
```
nix run github:nixos/nixpkgs/nixos-22.11#xcircuit --refresh
```

[nixos-23.05](https://github.com/NixOS/nixpkgs/blob/ea4c80b39be4c09702b0cb3b42eab59e2ba4f24b/pkgs/applications/science/electronics/xcircuit/default.nix) fails
```
nix run github:nixos/nixpkgs/nixos-23.05#xcircuit --refresh
```

I can't see much difference between the two, I think it's just a newer source archive fetched from Github vs. opencircuitdesign.com, which would kind of indicate it's an xcircuit issue.  I'm just not sure how it could be...
