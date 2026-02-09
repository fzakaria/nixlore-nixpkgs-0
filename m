From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reqable: add wrapGAppsHook3 to fix GSettings runtime error
Date: Mon, 09 Feb 2026 11:29:43 +0000
Message-ID: <484793.rc2782120193@nixpkgs.nixlore.dev>
In-Reply-To: <484793.patch.477c1d80fc7a@nixpkgs.nixlore.dev>
References: <484793@nixpkgs.nixlore.dev> <484793.patch.477c1d80fc7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484793#discussion_r2782120193
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix

```suggestion
   makeWrapper $out/share/reqable/reqable $out/bin/reqable \
     --prefix LD_LIBRARY_PATH : $out/share/reqable/lib \
     ''${gappsWrapperArgs[@]}
```

Sorry to bother again. After building on my machine, the `gappsWrapperArgs` parameters should be passed directly to `makeWrapper`.
