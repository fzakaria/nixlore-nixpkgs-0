From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Thu, 16 Oct 2025 11:43:22 +0000
Message-ID: <449760.rc2435589751@nixpkgs.nixlore.dev>
In-Reply-To: <449760.rc2423512267@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev> <449760.rc2423512267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#discussion_r2435589751
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
> @@ -120,22 +87,28 @@ stdenv.mkDerivation {
> [...]
> -    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> -    license = lib.licenses.mpl20;
> -    maintainers = with lib.maintainers; [ lovesegfault ];
> -    platforms = builtins.attrNames mozillaPlatforms;
> -    hydraPlatforms = [ ];
> -  };
> +in
> +callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {

@iniw, could you change `default.nix` like this?

```nix
{
  lib,
  stdenv,
  ...
  # Dependencies for Linux
  ...
  # Dependencies for Darwin
  ...
}:

let
  ...
in
  if stdenv.hostPlatform.isDarwin then
    import ./darwin.nix {
      ...
    }
  else
    import ./linux.nix {
      ...
    }
```
