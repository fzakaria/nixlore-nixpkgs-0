From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-binary-encoding: init at 1.36.0
Date: Mon, 06 Oct 2025 18:18:29 +0000
Message-ID: <449202.rc2407816832@nixpkgs.nixlore.dev>
In-Reply-To: <449202.patch.f64b99e4b07d@nixpkgs.nixlore.dev>
References: <449202@nixpkgs.nixlore.dev> <449202.patch.f64b99e4b07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449202#discussion_r2407816832
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple-binary-encoding/package.nix b/pkgs/by-name/si/simple-binary-encoding/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  gradleBuildTask = "build";
> +
> +  doCheck = true;
> +  gradleCheckTask = "runJavaExamples";
> +
> +  outputs = [
> +    "out"
> +    "all"

This is not evaluatable because the `.all` attribute is used for the list of all derivation outputs. This is also why CI fails.
