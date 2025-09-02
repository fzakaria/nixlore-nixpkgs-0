From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: use `systemdLibs`, minor cleanup
Date: Tue, 02 Sep 2025 09:44:26 +0000
Message-ID: <439122.rc2315538761@nixpkgs.nixlore.dev>
In-Reply-To: <439122.patch.6fdf69579f43@nixpkgs.nixlore.dev>
References: <439122@nixpkgs.nixlore.dev> <439122.patch.6fdf69579f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439122#discussion_r2315538761
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -190,13 +191,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      moveToOutput "bin/lastlog2" "$lastlog"
>      ln -svf "$lastlog/bin/"* $bin/bin/
> +
> +    substituteInPlace $lastlog/lib/systemd/system/lastlog2-import.service \
> +      --replace-fail "/usr/bin/mv" "${lib.getExe' coreutils "mv"}"
>    ''
>    + lib.optionalString (withLastlog && systemdSupport) ''
>      moveToOutput "lib/systemd/system/lastlog2-import.service" "$lastlog"

```suggestion
  ''
  + lib.optionalString (withLastlog && systemdSupport) ''
    moveToOutput "lib/systemd/system/lastlog2-import.service" "$lastlog"
    substituteInPlace $lastlog/lib/systemd/system/lastlog2-import.service \
      --replace-fail "/usr/bin/mv" "${lib.getExe' coreutils "mv"}"
```
otherwise this breaks
