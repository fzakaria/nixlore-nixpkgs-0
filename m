From: "Efon845939" <Efon845939@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-island-of-linux: init at 1.1.3
Date: Thu, 10 Dec 2026 09:47:59 +0000
Message-ID: <600246.rc4870357217@nixpkgs.nixlore.dev>
In-Reply-To: <600246.rc4870171860@nixpkgs.nixlore.dev>
References: <600246@nixpkgs.nixlore.dev> <600246.rc4870171860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600246#discussion_r4870357217
X-GitHub-Login: Efon845939
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-island-of-linux/package.nix b/pkgs/by-name/th/the-island-of-linux/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +    substitute systemd/island-resource-guard.service.in \
> +      "$out/lib/systemd/user/island-resource-guard.service" \
> +      --replace-fail "@RESOURCE_GUARD_PY@" "$out/share/plasma/plasmoids/com.arvin.dynamicisland/contents/code/resource_guard.py" \
> +      --replace-fail "/usr/bin/python3" "${pythonEnv}/bin/python3"
> +
> +    runHook postInstall
> +  '';

Fair point! Updated upstream in [`v1.1.3`](https://github.com/Efon845939/the-island-of-linux/releases/tag/v1.1.3) so `build_native.py` (`--python-bin`, `pkg-config` `libexecdir` `moc` lookup, automatic `*.moc` cleanup) and `install.py` (`--prefix` packaging mode) handle the build, symlink, and `@ISLAND_RESOURCE_GUARD_CMD@` unit template cleanly. Nixpkgs no longer duplicates `moc`/`g++` rules or patches `/usr/bin/python3`.
