From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Fri, 10 Apr 2026 21:06:41 +0000
Message-ID: <428742.rc3066742105@nixpkgs.nixlore.dev>
In-Reply-To: <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r3066742105
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,108 +1,200 @@
> [...]
> +    chmod -R u+w electron-dist
> +
> +    pushd electron-dist
> +    zip -0Xqr ../electron.zip .
> +    popd
> +
> +    rm -r electron-dist
> +

```suggestion
    touch electron
    zip -0Xqr electron.zip electron
    rm electron
```

Actually electron-packager only looks for this one file, at least on Linux. On macOS, it may look for `Info.plist` or something. If this causes a problem on macOS, patch `script/build.ts` to force it to build for Linux (the result can still run on macOS anyway because we use Electron in nixpkgs).
