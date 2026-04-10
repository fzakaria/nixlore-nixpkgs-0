From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Fri, 10 Apr 2026 21:33:37 +0000
Message-ID: <428742.rc3066846510@nixpkgs.nixlore.dev>
In-Reply-To: <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r3066846510
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,108 +1,200 @@
> [...]
> +    zip -0Xqr ../electron.zip .
> +    popd
> +
> +    rm -r electron-dist
> +
> +    substituteInPlace node_modules/electron-packager/src/index.js \
> +      --replace-fail "await this.getElectronZipPath(downloadOpts)" "\"$(pwd)/electron.zip\""
> +  '';

In this case, it is better to just patch `script/build.ts` instead of patching deep into `node_modules`. There is an option called [`electronZipDir`](https://electron.github.io/packager/main/interfaces/Options.html#electronZipDir) in electron-packager options that you can use. It will then look for this zip file at `${electronZipDir}/electron-v${electron.version}-${stdenv.hostPlatform.node.platform}-${stdenv.hostPlatform.node.arch}.zip`.
