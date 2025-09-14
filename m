From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] love2d: add Darwin platform support
Date: Sun, 14 Sep 2025 02:32:51 +0000
Message-ID: <442769.rc2347083129@nixpkgs.nixlore.dev>
In-Reply-To: <442769.rc2347030373@nixpkgs.nixlore.dev>
References: <442769@nixpkgs.nixlore.dev> <442769.rc2347030373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442769#discussion_r2347083129
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
> @@ -56,22 +57,71 @@ stdenv.mkDerivation rec {
> [...]
> +      sed -i 's|love::macosx::checkDropEvents()|std::string("")|g' src/love.cpp
> +      sed -i 's|love::macosx::getLoveInResources()|std::string("")|g' src/love.cpp
> +
> +      echo "=== Verifying patch ==="
> +      grep -n 'std::string("")' src/love.cpp || echo "Stub replacement verification failed"
> +    else
> +      echo "ERROR: macOS source file not found"
> +    fi

done!
