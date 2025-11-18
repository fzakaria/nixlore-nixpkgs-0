From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Tue, 18 Nov 2025 08:01:23 +0000
Message-ID: <449037.rc2536732112@nixpkgs.nixlore.dev>
In-Reply-To: <449037.rc2466847200@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev> <449037.rc2466847200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#discussion_r2536732112
X-GitHub-Login: britter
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

I thought about this again and now I'm wondering if it's really what we want to do, see https://github.com/NixOS/nixpkgs/issues/453296#issuecomment-3546033010. WDYT?
