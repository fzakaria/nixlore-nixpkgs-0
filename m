From: "luckypajamas42" <luckypajamas42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: changedetection-io: Exception: No module named 'playwright'
Date: Tue, 30 Dec 2025 21:47:35 +0000
Message-ID: <466066.c3700630062@nixpkgs.nixlore.dev>
In-Reply-To: <466066@nixpkgs.nixlore.dev>
References: <466066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466066#issuecomment-3700630062
X-GitHub-Login: luckypajamas42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this `overrideAttrs` works for me.

```nix
{ pkgs, ... }: {
  services.changedetection-io = {
    enable = true;
    playwrightSupport = true;
    package = pkgs.changedetection-io.overrideAttrs (old: { propagatedBuildInputs = old.propagatedBuildInputs ++ [ pkgs.python3.pkgs.playwright ]; });
  };
}
```
