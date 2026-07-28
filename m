From: "joshgodsiff" <joshgodsiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: 1.68.0 -> 1.72.1
Date: Tue, 28 Jul 2026 00:50:37 +0000
Message-ID: <546252.rc3661965657@nixpkgs.nixlore.dev>
In-Reply-To: <546252.rc3660044318@nixpkgs.nixlore.dev>
References: <546252@nixpkgs.nixlore.dev> <546252.rc3660044318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546252#discussion_r3661965657
X-GitHub-Login: joshgodsiff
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

Plain `jre_minimal` does not work - it provides insufficient modules by default (it's missing `logging`, etc).

The `jre_minimal` thing itself was based on a suggestion by @SuperSandro2000 in the previous PR to try using a minimal JRE.

Looking around other packages, there are 20-odd packages using `jre_minimal`, and the majority of them are doing basically the same thing I'm doing here. That said, I don't really care - I'm just trying to bump the version; the rest of this is boyscouting. I'm happy to revert it to regular `jre` and `jdk`, if wanted.
