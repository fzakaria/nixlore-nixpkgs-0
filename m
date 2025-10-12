From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Sun, 12 Oct 2025 17:27:54 +0000
Message-ID: <449760.rc2424644043@nixpkgs.nixlore.dev>
In-Reply-To: <449760.rc2423512267@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev> <449760.rc2423512267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#discussion_r2424644043
X-GitHub-Login: iniw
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

I based this on the [`wechat`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/we/wechat/package.nix) package that was recommended as an example :)

But anyways, I'm not sure what that would look like - the darwin and linux derivations have different dependencies. Does the top level package (`default.nix`) take both the linux *and* darwin dependencies and manually pass them along? Seems pretty easy to get them out of sync.

Do you mind expanding on this a little bit more?
