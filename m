From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7_0: Init at 7.0.0
Date: Tue, 10 Mar 2026 21:45:52 +0000
Message-ID: <461231.rc2914653346@nixpkgs.nixlore.dev>
In-Reply-To: <461231.patch.fb465265edb4@nixpkgs.nixlore.dev>
References: <461231@nixpkgs.nixlore.dev> <461231.patch.fb465265edb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461231#discussion_r2914653346
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
> @@ -30,7 +31,14 @@ stdenv.mkDerivation rec {
> [...]
> +      if (lib.versionAtLeast version "7.0") then
> +        openjdk21_headless
> +      else if (lib.versionAtLeast version "5.0") then
> +        openjdk17_headless
> +      else
> +        openjdk11_headless
> +    }"
>      "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ systemd ]}"

I do not know, if this should be set.  I do not see difference with/or without adding systemd library... 
but: 

```
WARN : oshi.software.os.linux.LinuxOperatingSystem - Did not find udev library in operating system. Some features may not work.
 WARN : oshi.hardware.platform.linux.LinuxHWDiskStore - Disk Store information requires libudev, which is not present.
```

the udev should be added to the LD_LIBRARY_PATH  (but only if the host is Linux), something like: 

```
  ]
  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
    "--prefix LD_LIBRARY_PATH : ${
      lib.makeLibraryPath [
        udev
      ]
    }"
```
