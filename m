From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nheko: unusably slow scrolling
Date: Tue, 06 Oct 2026 19:04:32 +0000
Message-ID: <570910.c6023449810@nixpkgs.nixlore.dev>
In-Reply-To: <570910@nixpkgs.nixlore.dev>
References: <570910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570910#issuecomment-6023449810
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can patch the package manually like this. I'm not able to test if actually runs, but the build works fine:
```nix
{
  pkgs ? import <nixpkgs> { },
}:
pkgs.nheko.overrideAttrs (
  finalAttrs: previousAttrs: {
    patches = previousAttrs.patches ++ [
      (pkgs.fetchpatch {
        url = "https://github.com/ReillyBrogan/nheko/commit/c9f1a449d825d5879735f95ebfb0c7acec101226.patch";
        hash = "sha256-hYG/nFPTJSRVadt7H4CgefBCwEAKCR7xU5hA5pTzpXU=";
      })
    ];
  }
)
```
