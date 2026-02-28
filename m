From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attyx: init at 0.2.47
Date: Sat, 28 Feb 2026 19:43:38 +0000
Message-ID: <495068.rc2867811913@nixpkgs.nixlore.dev>
In-Reply-To: <495068.patch.9feb2a0ed0eb@nixpkgs.nixlore.dev>
References: <495068@nixpkgs.nixlore.dev> <495068.patch.9feb2a0ed0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495068#discussion_r2867811913
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attyx/package.nix b/pkgs/by-name/at/attyx/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  dontConfigure = true;
> +  dontInstall = true;
> +  dontCheck = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    export HOME=$TMPDIR

Add `writableTmpDirAsHomeHook` to `nativeBuildInputs` instead.
