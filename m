From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Wed, 15 Oct 2025 05:36:50 +0000
Message-ID: <449760.rc2431176231@nixpkgs.nixlore.dev>
In-Reply-To: <449760.rc2423512267@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev> <449760.rc2423512267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#discussion_r2431176231
X-GitHub-Login: Prince213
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

Just tried and you can't override through callPackages, I'd suggest doing something like:
```
{
  # linux dependencies
  ...,

  # darwin ones
  ...,
}:
```
in package.nix, and then callPackage with inherit for each platform separately.
