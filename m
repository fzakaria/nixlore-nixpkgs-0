From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yasr: fix build with gcc15
Date: Fri, 24 Apr 2026 11:26:32 +0000
Message-ID: <511186.rc3137365584@nixpkgs.nixlore.dev>
In-Reply-To: <511186.patch.a5789507f570@nixpkgs.nixlore.dev>
References: <511186@nixpkgs.nixlore.dev> <511186.patch.a5789507f570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511186#discussion_r3137365584
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yasr/package.nix b/pkgs/by-name/ya/yasr/package.nix
> @@ -19,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (fetchDebianPatch {
> +      pname = "yasr";
> +      version = "0.6.9";
> +      debianRevision = "12";
> +      patch = "gcc-15";
> +      hash = "sha256-KraGxm1RegJpDGQMlo7OaLFBf8l+V8VO65ftjGDOJeg=";
> +    })
>    ]; # taken from the debian yasr package

```suggestion

  postInstall = ''
    mv $out/bin/yasr $out/bin/yasr-unwrapped
    makeWrapper $out/bin/yasr-unwrapped $out/bin/yasr \
      --prefix PATH : ${lib.makeBinPath [ eflite ]}
  '';

```
