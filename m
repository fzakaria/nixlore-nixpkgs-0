From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 04 May 2026 12:41:07 +0000
Message-ID: <507754.rc3181587076@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3178290279@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3178290279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3181587076
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,256 @@
> [...]
> +    cp -R ${finalAttrs.passthru.frontendDeps}/node_modules .
> +    chmod -R u+w node_modules
> +    patchShebangs node_modules
> +    export HOME=$TMPDIR
> +    bun run build
> +  '';
> +
> +  doCheck = false;

> It fails because the dropped-in location doesn't have a cargo.toml. The Rust code is in src-tauri, and check doesn't seem to acknowledge it even though cargoRoot is set.

As I asked, please write a comment _in the code_ to explain this. Have you tried to `cd src-tauri` in a `preCheck`?
