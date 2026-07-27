From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: 1.68.0 -> 1.72.1
Date: Mon, 27 Jul 2026 19:34:53 +0000
Message-ID: <546252.rc3660340804@nixpkgs.nixlore.dev>
In-Reply-To: <546252.rc3660044318@nixpkgs.nixlore.dev>
References: <546252@nixpkgs.nixlore.dev> <546252.rc3660044318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546252#discussion_r3660340804
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
> @@ -1,30 +1,48 @@
> [...]
> +      "java.logging"
> +      "java.naming"
> +      "java.xml"
> +      "jdk.crypto.ec"
> +    ];
> +    jdk = jdk_headless;
> +  };
> +in

I think we can do something like `sonar-scanner-cli` + `sonar-scanner-cli-minimal` where `sonar-scanner-cli` uses plain `jre` and `sonar-scanner-cli-minimal` overrides with a custom JRE.

https://github.com/NixOS/nixpkgs/blob/624af665418d3c65d544145b4d34ad696439570e/pkgs/by-name/so/sonar-scanner-cli/package.nix

https://github.com/NixOS/nixpkgs/blob/624af665418d3c65d544145b4d34ad696439570e/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix

See https://github.com/NixOS/nixpkgs/pull/409394 for more details.
