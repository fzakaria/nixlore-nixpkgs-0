From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Sat, 29 Nov 2025 05:29:19 +0000
Message-ID: <449037.rc2572814168@nixpkgs.nixlore.dev>
In-Reply-To: <449037.rc2466844830@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev> <449037.rc2466844830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#discussion_r2572814168
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -203,12 +206,36 @@ let
> [...]
> +
> +          # Just use the existing gradle wrapper (usually called `gradlew`).
> +          mkdir -p $out/bin
> +          cp bin/gradle $out/bin
> +          patchShebangs --host $out/bin/gradle
> +
> +          # Use the path where we installed Gradle, and delete
> +          # the default memory setting to preserve compatibility with prior nixpkgs versions

As mentioned below I'm no longer messing with the wrapper script this way (now it's just changing the gradle lib path).
