From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy: init at 1.68.0
Date: Tue, 28 Oct 2025 11:37:01 +0000
Message-ID: <455938.rc2469204784@nixpkgs.nixlore.dev>
In-Reply-To: <455938@nixpkgs.nixlore.dev>
References: <455938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455938#discussion_r2469204784
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy/package.nix b/pkgs/by-name/sm/smithy/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +    if [ -f $out/bin/smithy ]; then
> +      wrapProgram $out/bin/smithy \
> +        --set JAVA_HOME "${jre}" \
> +        --set JAVACMD "${jre}/bin/java" \
> +        --set DEFAULT_JVM_OPTS ""
> +    else
> +      echo "Could not find smithy binary at bin/smithy"

Don't mask the original error message
