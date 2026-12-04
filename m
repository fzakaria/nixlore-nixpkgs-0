From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Fri, 04 Dec 2026 09:53:44 +0000
Message-ID: <575192.c7407961465@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-7407961465
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@itzTheMeow from a cursory inspection, it would seem so

If you want to use a locally built module while the PR goes through, you should be able to do it by getting the package definition from the PR (assuming it causes no problems on your system - as you can see the PR causes build failures) and replacing your config's `extraModulePackages` with something like:

```nix
boot.extraModulePackages = [
  # ... other modules if you have them
  (config.boot.kernelPackages.callPackage "path/to/pr/rtl8821cu/default.nix" { })
];
```
