From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cosign
Date: Tue, 04 Nov 2025 09:08:34 +0000
Message-ID: <456842.c3484756863@nixpkgs.nixlore.dev>
In-Reply-To: <456842@nixpkgs.nixlore.dev>
References: <456842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456842#issuecomment-3484756863
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seeing the same issue. Anybody got a workaround?

Here is an overlay that minimizes the number of rebuilds by limiting the change to cosign. If you are facing issues with other packages, just overlay `go_1_25` directly instead:

```nix
  final: prev: {
    go_1_25_3 = prev.go_1_25.overrideAttrs (finalAttrs: prevAttrs: {
      version = "1.25.3";
      src = final.fetchurl {
        url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
        hash = "sha256-qBpLpZPQAV4QxR4mfeP/B8eskU38oDfZUX0ClRcJd5U=";
      };
    });

    buildGo1253Module = prev.buildGoModule.override {
      go = final.go_1_25_3;
    };

    cosign = prev.cosign.override {
      buildGoModule = final.buildGo1253Module;
    };
  };
```
