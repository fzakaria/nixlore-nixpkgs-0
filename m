From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kor: use finalAttrs and versionCheckHook
Date: Wed, 03 Sep 2025 13:59:40 +0000
Message-ID: <439831.rc2319082648@nixpkgs.nixlore.dev>
In-Reply-To: <439831.rc2319035789@nixpkgs.nixlore.dev>
References: <439831@nixpkgs.nixlore.dev> <439831.rc2319035789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439831#discussion_r2319082648
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kor/package.nix b/pkgs/by-name/ko/kor/package.nix
> @@ -2,37 +2,43 @@
> [...]
> +    "-X github.com/yonahd/kor/pkg/utils.Version=${finalAttrs.version}"
>    ];
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "kor version";
> +    version = "v${finalAttrs.version}";
> +  };

I have seen both approaches. Is that the more desired one?
