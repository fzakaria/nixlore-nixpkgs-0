From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.discover: fwupd should be optional dependency
Date: Thu, 29 Jan 2026 13:22:42 +0000
Message-ID: <484054.c3817670267@nixpkgs.nixlore.dev>
In-Reply-To: <484054@nixpkgs.nixlore.dev>
References: <484054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484054#issuecomment-3817670267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need to do something like as we compile fwupd in per default.

```nix
nixpkgs.overlays = [ {
  kdePackages = prev.kdePackages.overrideScope (kde-final: kde-prev: {
    discover = kde-prev.discover.override {
      fwupd = null;
    };
  };
} ];
```
