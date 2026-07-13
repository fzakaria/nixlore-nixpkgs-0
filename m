From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.8.0
Date: Mon, 13 Jul 2026 18:39:52 +0000
Message-ID: <496568.rc3573240218@nixpkgs.nixlore.dev>
In-Reply-To: <496568.patch.d1c5dde9c639@nixpkgs.nixlore.dev>
References: <496568@nixpkgs.nixlore.dev> <496568.patch.d1c5dde9c639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496568#discussion_r3573240218
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmaware/package.nix b/pkgs/by-name/vm/vmaware/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "-march=native" "" \
> +      --replace-fail "-mtune=native" "" \
> +      --replace-fail "DESTINATION /usr/bin" "DESTINATION $out/bin" \
> +      --replace-fail "DESTINATION /usr/include" "DESTINATION $out/include"
> +  '';

These no longer match
```suggestion
```
