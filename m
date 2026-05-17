From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jspecify: build fromSource with gradle
Date: Sun, 17 May 2026 22:30:25 +0000
Message-ID: <521149.rc3255590859@nixpkgs.nixlore.dev>
In-Reply-To: <521149.patch.4d07bd6b4660@nixpkgs.nixlore.dev>
References: <521149@nixpkgs.nixlore.dev> <521149.patch.4d07bd6b4660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521149#discussion_r3255590859
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jspecify/package.nix b/pkgs/by-name/js/jspecify/package.nix
> @@ -1,25 +1,49 @@
> [...]
> +  # JSpecify's build.gradle reads JAVA_VERSION (defaults to 11). Pin it so Gradle's
> +  # toolchain machinery resolves to the JDK we provide instead of trying
> +  # to auto-download one.
> +  env.JAVA_VERSION = "21";
> +
> +  gradleBuildTask = "assemble";
> +
> +  doCheck = false;

Please add a comment explaining why we can't run the checks.
