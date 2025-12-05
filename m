From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: build JAR from source
Date: Fri, 05 Dec 2025 17:38:55 +0000
Message-ID: <467584.rc2593449714@nixpkgs.nixlore.dev>
In-Reply-To: <467584.rc2592094681@nixpkgs.nixlore.dev>
References: <467584@nixpkgs.nixlore.dev> <467584.rc2592094681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467584#discussion_r2593449714
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
> @@ -1,39 +1,85 @@
> [...]
> +    "org.apache.maven.surefire:surefire-junit4:3.0.0-M2"
> +    "org.apache.maven.surefire:surefire-junit-platform:2.22.2"
> +    "org.apache.maven.surefire:surefire-junit-platform:3.0.0-M2"
> +    "org.apache.maven.surefire:surefire-junit-platform:3.2.5"
> +    "org.junit.platform:junit-platform-surefire-provider:1.3.2"
> +  ];
> +
> +  doCheck = false;

We have to pull the dependencies anyways since they're required to build the tests (and even when you're not running the tests it seems like a good idea to build them). I had some remaining troubles with the tests yesterday, but I was able to figure out a way to enable the tests (by skipping the integration tests that require networking)  in the meantime, so we don't need to worry about this anymore.
