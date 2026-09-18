From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlstarlet: 1.6.1 -> 1.7.0
Date: Fri, 18 Sep 2026 15:03:58 +0000
Message-ID: <564063.c5731924762@nixpkgs.nixlore.dev>
In-Reply-To: <564063@nixpkgs.nixlore.dev>
References: <564063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564063#issuecomment-5731924762
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled the docs since it was using the internet to pull it in. But is
that usually important to include in a nix pkg?

I could probably pre-download it then apply it as a (large) patch.

On Fri, Sep 18, 2026 at 6:13 AM Peder Bergebakken Sundt <
***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/by-name/xm/xmlstarlet/package.nix
> <https://github.com/NixOS/nixpkgs/pull/564063#discussion_r4047025091>:
>
> >    buildInputs = [
>      libxml2
>      libxslt
>    ];
>
> -  patches = [
> -    (fetchpatch {
> -      name = "0001-Fix-build-with-libxml2-2.12.patch";
> -      url = "https://sourceforge.net/p/xmlstar/patches/_discuss/thread/890e29655a/66ca/attachment/0001-Fix-build-with-libxml2-2.12.patch";
> -      hash = "sha256-XEk7aFOdrzdec1j2ffERJQbLH0AUNJA52QwA9jf4XWA=";
> -    })
> -    (fetchurl {
> -      name = "libxml-2.14.patch";
> -      url = "https://github.com/termux/termux-packages/raw/39135f3f1190268d127b998c2c6040d9af611ba5/packages/xmlstarlet/libxml2-2.14-attribute-unused.patch";
> -      hash = "sha256-zHkUQsrhPLWI3kdfCITbcixpBmDRmxSM2Viz5R+8q5E=";
> -    })
> -  ];
> +  configureFlags = [ "--disable-install-docs" ];
>
> Please add a comment describing why
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/564063?email_source=notifications&email_token=A3QHV6JDLKQM57BIUNGNG3D5PUYGHA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKMRUHAYTIOBUGAZKM4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJLDGN5XXIZLSL5RWY2LDNM#pullrequestreview-5248148402>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6IOW24SWFQZQCXCMQD5PUYGHAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GU2DQMJVGEZTKNJUUF3AE>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/A3QHV6KXCIX66ZYQ4W4RIR35PUYGHA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKMRUHAYTIOBUGAZKM4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJKTGN5XXIZLSL5UW64Y>
> and Android
> <https://github.com/notifications/mobile/android/A3QHV6LBJDRO2XUMQSH6O3T5PUYGHA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKMRUHAYTIOBUGAZKM4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJLTGN5XXIZLSL5QW4ZDSN5UWI>.
> Download it today!
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
