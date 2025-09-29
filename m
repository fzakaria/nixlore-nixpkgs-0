From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy: init at 1.62.0
Date: Mon, 29 Sep 2025 16:36:51 +0000
Message-ID: <447158.rc2388585160@nixpkgs.nixlore.dev>
In-Reply-To: <447158.patch.148b4a29474b@nixpkgs.nixlore.dev>
References: <447158@nixpkgs.nixlore.dev> <447158.patch.148b4a29474b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447158#discussion_r2388585160
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy/package.nix b/pkgs/by-name/sm/smithy/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +        --set JAVA_HOME "${jre}" \
> +        --set JAVACMD "${jre}/bin/java" \
> +        --set DEFAULT_JVM_OPTS ""
> +    else
> +      echo "Could not find smithy binary at bin/smithy"
> +      exit 1
> +    fi
> +

One thing I would look at is:

1. Are there items that can be deleted? 
This would reduce the size of the package when users download it.

2. Is there anything that can be replaced with Nixpkgs-built equivalents
There are shared libraries that could probably be replaced with their Nixpkgs equivalents (via symlink). This is will:

   1. Reduce duplication of build artifacts
   2. Ensure that security patches reach this package
