From: "marie-bnl" <marie-bnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-chili-theme: module "QtQuick.Controls" failed to load
Date: Wed, 17 Sep 2025 17:41:17 +0000
Message-ID: <443812.c3303979680@nixpkgs.nixlore.dev>
In-Reply-To: <443812@nixpkgs.nixlore.dev>
References: <443812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443812#issuecomment-3303979680
X-GitHub-Login: marie-bnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `pkgs.libsForQt5.qt5.qtquickcontrols` to `environment.systemPackages` fixes the issue on the user side. There should be a fix on the package side though.

I have tried patching the package to add the dependency to its `buildInputs`:

```nix
environment.systemPackages = with pkgs; [
    (sddm-chili-theme.overrideAttrs(oldAttrs: {
      buildInputs = (oldAttrs.buildInputs or []) ++ [
        libsForQt5.qt5.qtquickcontrols
      ];
    }))
  ];
```

and `propagatedBuildInputs`:

```nix
environment.systemPackages = with pkgs; [
    (sddm-chili-theme.overrideAttrs(oldAttrs: {
      propagatedBuildInputs = (oldAttrs.propagatedBuildInputs or []) ++ [
        libsForQt5.qt5.qtquickcontrols
      ];
    }))
  ];
```

But none worked.

~~Edit: It looks like adding it to `nativeBuildInputs` works.~~ Nevermind it doesn't work with `nativeBuildInputs` either.
