From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: use `systemdLibs`, minor cleanup
Date: Tue, 02 Sep 2025 11:53:19 +0000
Message-ID: <439122.rc2315849642@nixpkgs.nixlore.dev>
In-Reply-To: <439122.patch.6fdf69579f43@nixpkgs.nixlore.dev>
References: <439122@nixpkgs.nixlore.dev> <439122.patch.6fdf69579f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439122#discussion_r2315849642
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -164,52 +166,48 @@ stdenv.mkDerivation (finalPackage: rec {
> [...]
> -      ln -svf "$man/share/man/man1/hexdump.1" "$man/share/man/man1/hd.1"
> +  ''
> +  + lib.optionalString (withLastlog && systemdSupport) ''
> +    moveToOutput "lib/systemd/system/lastlog2-import.service" "$lastlog"
> +    substituteInPlace $lastlog/lib/systemd/system/lastlog2-import.service \
> +      --replace-fail "/usr/bin/mv" "${lib.getExe' coreutils "mv"}"
> +    substituteInPlace $lastlog/lib/systemd/system/lastlog2-import.service \
> +      --replace-fail "$bin/bin/lastlog2" "$lastlog/bin/lastlog2"

```suggestion
    substituteInPlace $lastlog/lib/systemd/system/lastlog2-import.service \
      --replace-fail "/usr/bin/mv" "${lib.getExe' coreutils "mv"}" \
      --replace-fail "$bin/bin/lastlog2" "$lastlog/bin/lastlog2"
```
No need to do two calls to `substituteInPlace`  for the same file, other than that thank you
