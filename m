From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Wed, 05 Aug 2026 21:39:34 +0000
Message-ID: <506686.rc3724254897@nixpkgs.nixlore.dev>
In-Reply-To: <506686.patch.bd9fc106bbd1@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev> <506686.patch.bd9fc106bbd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#discussion_r3724254897
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-client/package.nix b/pkgs/by-name/ac/actual-client/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +    copyDesktopItems
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export HOME=$(mktemp -d)
> +

I think it would be good to ensure here in the build phase that the electron version expected by actual is the same major version as provided by nixpkgs. Something like this (untested):

```bash
    upstreamElectronMajor=$(${lib.getExe jq} -r '.devDependencies.electron | match("[0-9]+").string' packages/desktop-electron/package.json)
    if [[ "$upstreamElectronMajor" != "${lib.versions.major electron.version}" ]]; then
      echo "Electron major version mismatch: Actual expects $upstreamElectronMajor, nixpkgs provides ${electron.version}" >&2
      exit 1
    fi
```
