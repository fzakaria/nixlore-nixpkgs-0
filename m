From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.3 -> 1.2026.6, build from source
Date: Wed, 01 Jul 2026 14:55:22 +0000
Message-ID: <534611.rc3506920449@nixpkgs.nixlore.dev>
In-Reply-To: <534611.patch.6aa7ffd9fc8c@nixpkgs.nixlore.dev>
References: <534611@nixpkgs.nixlore.dev> <534611.patch.6aa7ffd9fc8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534611#discussion_r3506920449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix
> @@ -1,54 +1,122 @@
> [...]
> +    rm -fv src/main/resources/net/sourceforge/plantuml/windowsdot/graphviz.dat
> +
> +    # Avoid requiring git
> +    sed -i '/^gitProperties {/a\    failOnNoGitDirectory = false' build.gradle.kts
> +
> +    # Bake version/commit into CompilationInfo.java directly (patchCompilationInfo
> +    # is not wired automatically and depends on git.properties)
> +    sed -i "s/[$]version[$]/${finalAttrs.version}/g" src/main/java/net/sourceforge/plantuml/version/CompilationInfo.java

Please use substituteInPlace with --replace-fail
