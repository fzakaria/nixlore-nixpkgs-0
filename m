From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Thu, 06 Nov 2025 05:12:36 +0000
Message-ID: <449037.rc2497434093@nixpkgs.nixlore.dev>
In-Reply-To: <449037.rc2466847200@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev> <449037.rc2466847200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#discussion_r2497434093
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -203,12 +206,36 @@ let
> [...]
> +          # Use the path where we installed Gradle, and delete
> +          # the default memory setting to preserve compatibility with prior nixpkgs versions
> +          # that did not explicitly set the memory (especially to something so low).
> +          substituteInPlace $out/bin/gradle \
> +            --replace-fail '$APP_HOME/lib' '$APP_HOME/lib/gradle/lib' \
> +            --replace-fail '"-Xmx64m" "-Xms64m"' ""
> +
> +          # Ensure that JAVA_HOME is set so the installed Gradle wrapper picks it up.

Fixed with set-default.
