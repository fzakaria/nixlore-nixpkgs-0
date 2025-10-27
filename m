From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Mon, 27 Oct 2025 19:30:58 +0000
Message-ID: <449037.rc2466844830@nixpkgs.nixlore.dev>
In-Reply-To: <449037.patch.dd421437cea9@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev> <449037.patch.dd421437cea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#discussion_r2466844830
X-GitHub-Login: britter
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

I think we should go all the way and just not mess with the wrapper script. If we add this change to the release notes as a breaking change and merge this after 25.11, I think it's fine to do.
