From: "u3kkasha" <u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sun, 24 May 2026 09:27:04 +0000
Message-ID: <523246.rc3294199007@nixpkgs.nixlore.dev>
In-Reply-To: <523246.rc3294055762@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev> <523246.rc3294055762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#discussion_r3294199007
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    tar -xzf $src
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp antigravity $out/bin/agy

Thank you so much for the detailed feedback! I've implemented all of your suggestions:

- Switched to `fetchzip` and removed the manual `unpackPhase`.
- Simplified the `installPhase` using a single `install` command.
- Renamed the binary to `agy` (and updated `mainProgram`). I initially hesitated on renaming, but after checking, I realized this is necessary to avoid a direct filename collision with the existing `pkgs.antigravity` (the GUI app) which also provides an `antigravity` binary.
- Cleaned up the `meta` block and `nativeBuildInputs`.

I'm still very much learning the Nixpkgs conventions, so I truly appreciate your patience and guidance in helping me get this right!
