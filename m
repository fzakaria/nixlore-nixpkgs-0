From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beammp-launcher: init at 2.7.0
Date: Wed, 03 Sep 2025 22:48:07 +0000
Message-ID: <439559.rc2320407347@nixpkgs.nixlore.dev>
In-Reply-To: <439559.rc2319817192@nixpkgs.nixlore.dev>
References: <439559@nixpkgs.nixlore.dev> <439559.rc2319817192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439559#discussion_r2320407347
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beammp-launcher/package.nix b/pkgs/by-name/be/beammp-launcher/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +
> +    cmake
> +    curl
> +    httplib
> +    nlohmann_json
> +    openssl

Wow. I didn't even know about `strictDeps`. Honestly I assumed, based on how Nix is in general, that something like that would be the default.

Anyways, it just made me add `copyDesktopItems` to `nativeBuildInputs`, and move everything but `installShellFiles` and `cmake` from `nativeBuildInputs` to `buildInputs`, because CMake would not even see the dependencies if I didn't move them to `buildInputs`. How's that even possible? AFAIK CMake doesn't check for runtime deps, only build time deps.

Also, am I meant to keep `strictDeps = true` inside the derivation? Currently I left it in there.
