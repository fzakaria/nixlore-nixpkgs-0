From: "ColorfulRhino" <ColorfulRhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.migraphx: Code object builds failing
Date: Tue, 10 Mar 2026 08:28:23 +0000
Message-ID: <498371.c4029572324@nixpkgs.nixlore.dev>
In-Reply-To: <498371@nixpkgs.nixlore.dev>
References: <498371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498371#issuecomment-4029572324
X-GitHub-Login: ColorfulRhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick reply and fix!
I can confirm I'm not getting any error after implementing the workaround you mentioned. This is very helpful, thank you!

This is the config I added as workaround which made it work:
```nix
environment.sessionVariables = {
    LD_LIBRARY_PATH = (lib.makeLibraryPath [ pkgs.rocmPackages.clr ]) + ":$LD_LIBRARY_PATH";
  };
```
