From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sat, 18 Apr 2026 18:39:13 +0000
Message-ID: <487711.rc3105641688@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2790523578@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2790523578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3105641688
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix

We should not drop `commandLineArgs` without thinking more carefully about a replacement (see https://github.com/NixOS/nixpkgs/pull/510420), but there is also no reason to complicate its handling. Previously only strings were supported for `commandLineArgs`, so we don't have to start supporting arrays. This can just be

```nix
electronWrapperArgs = "--add-flags ${commandLineArgs}";
```
