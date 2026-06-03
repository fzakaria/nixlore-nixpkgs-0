From: "p0lyw0lf" <p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd: build leaks (presumably) build tool "xtask"
Date: Wed, 03 Jun 2026 22:01:13 +0000
Message-ID: <512682.c4617080065@nixpkgs.nixlore.dev>
In-Reply-To: <512682@nixpkgs.nixlore.dev>
References: <512682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512682#issuecomment-4617080065
X-GitHub-Login: p0lyw0lf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running into this on stable 26.05 as well. According to search.nixos.org, the following packages are also affected:

+ [starpls](https://github.com/NixOS/nixpkgs/blob/b51242d7d43689db2f3be91bd05d5b24fbb469c4/pkgs/by-name/st/starpls/package.nix#L38)
+ [wgsl-analyzer](https://github.com/NixOS/nixpkgs/blob/b51242d7d43689db2f3be91bd05d5b24fbb469c4/pkgs/by-name/wg/wgsl-analyzer/package.nix#L32)

In the meantime, as a workaround, I've been using the following override:

```nix
(sd.overrideAttrs (
  final: prev: {
    postInstall = (prev.postInstall or "") + ''
      rm $out/bin/xtask
    '';
  }
))
```
