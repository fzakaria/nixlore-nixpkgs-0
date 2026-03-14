From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcad: init at 0.5.0
Date: Sat, 14 Mar 2026 17:24:16 +0000
Message-ID: <491431.rc2935555154@nixpkgs.nixlore.dev>
In-Reply-To: <491431.patch.2916a825307a@nixpkgs.nixlore.dev>
References: <491431@nixpkgs.nixlore.dev> <491431.patch.2916a825307a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491431#discussion_r2935555154
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +      ls -la ${clipper2}/lib/ || true
> +      ls -la ${glm}/lib/cmake/ || true
> +
> +      VENDOR_DIR="../microcad-0.3.0-vendor"
> +      DEPS_FILE=$(find "$VENDOR_DIR" -name manifoldDeps.cmake | head -n1)
> +      BUILD_RS=$(find "$VENDOR_DIR" -name build.rs -path "*/manifold-rs-*" | head -n1)
> +
> +      # ---- Patch manifoldDeps.cmake (unchanged) ----

All of this patching in `postPatch` should really be done in one or multiple `patches`. It's way too complex to be scripted in `postPatch` with sed, awk etc. like this and hardly auditable in the current state.

There is https://github.com/WilstonOreo/manifold-rs/commit/cba6b155f714a58777d7f0d45734aa1388265ec6 to remove the dependency on clipper, but ideally we should also de-vendor glm and manifold. There's an [upstream issue](https://github.com/WilstonOreo/manifold-rs/issues/11) that might help.
