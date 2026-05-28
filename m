From: "angelodlfrtr" <angelodlfrtr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mustang-cli: init at 2.23.1
Date: Thu, 28 May 2026 21:27:47 +0000
Message-ID: <518374.rc3320774536@nixpkgs.nixlore.dev>
In-Reply-To: <518374.rc3316337139@nixpkgs.nixlore.dev>
References: <518374@nixpkgs.nixlore.dev> <518374.rc3316337139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518374#discussion_r3320774536
X-GitHub-Login: angelodlfrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mustang-cli/package.nix b/pkgs/by-name/mu/mustang-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  jre_minimal,
> +  jdk_headless,
> +  makeWrapper,
> +  stripJavaArchivesHook,
> +}:
> +let
> +  # Upstream hardcodes an incorrect version string in the generated JAR filename.
> +  # Remove mismatchedVersion once fixed.

Ok, updated to latest version and now use a glob to match the jar filename since the new release has the same issue.

Also opened an issue about that (https://github.com/ZUGFeRD/mustangproject/issues/1131).

Since we match the generated jar with the glob, I also added automated update with nix-update-script.
