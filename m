From: "MasterEvarior" <MasterEvarior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.elijah-potter.harper: pin architecture to linux-x64
Date: Mon, 15 Jun 2026 20:13:07 +0000
Message-ID: <496604.c4712037874@nixpkgs.nixlore.dev>
In-Reply-To: <496604@nixpkgs.nixlore.dev>
References: <496604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496604#issuecomment-4712037874
X-GitHub-Login: MasterEvarior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Hi :)
Sorry for the wait, I had a pretty full weekend.

> These hashes are very manual and laborious to update
> 
> Do we need all the different sources when you delete all the binaries anyway? Could we instead make do with e.g. the x86_64-linux download only?

I do not see any objections to this from the point of view of the extension but I am not quite sure on how to implement this. Would something like this work:

```nix
 mktplcRef =
    let
      system = stdenvNoCC.hostPlatform.system;
      archs = {
        "x86_64-linux" = "linux-x64";
        "x86_64-darwin" = "darwin-x64";
        "aarch64-linux" = "linux-arm64";
        "aarch64-darwin" = "darwin-arm64";
      };
    in
    {
      name = "harper";
      publisher = "elijah-potter";
      version = harper.version;
      hash = "sha256-xCkGgDc2XfM1A2RkXC4CiMadVCuizrCqR7ZKAjh34RE";
      arch = archs.${system} or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
    };
```

> Since this is very dependent on harper.version consider adding this to harper.passthru.tests

Can do :+1:
