From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: 1.68.0 -> 1.72.1
Date: Mon, 27 Jul 2026 19:28:20 +0000
Message-ID: <546252.rc3660300178@nixpkgs.nixlore.dev>
In-Reply-To: <546252.rc3660044318@nixpkgs.nixlore.dev>
References: <546252@nixpkgs.nixlore.dev> <546252.rc3660044318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546252#discussion_r3660300178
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

https://docs.oracle.com/en/java/javase/17/docs/api/index.html

These look like built-in namespaces for JDK 17. I think we can probably just use `jre_minimal` without issue.

From the Smithy CLI's Gradle configuration, it looks like they're using JLink to build a custom JRE to minimize artifact size.

https://github.com/smithy-lang/smithy/blob/3c31fdb37a1455df75a784bc1e3b01aebc56679d/smithy-cli/build.gradle.kts#L116-L168

In our case, it's probably unnecessary since it actually just increases the build closure size instead (need `jdk_headless` + `jre_minimal` to build a new minimal JRE for little benefit). In practice, your system's overall runtime closure size increases as well since other Java application derivations are probably using `jre_minimal` already so you end up with 2 JRE derivations instead of just 1.
