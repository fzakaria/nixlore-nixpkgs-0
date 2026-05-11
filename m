From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcad: init at 0.5.0
Date: Mon, 11 May 2026 19:57:41 +0000
Message-ID: <491431.rc3221753077@nixpkgs.nixlore.dev>
In-Reply-To: <491431.rc2935555154@nixpkgs.nixlore.dev>
References: <491431@nixpkgs.nixlore.dev> <491431.rc2935555154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491431#discussion_r3221753077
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

Patches can either be fetched from upstream commits (like https://github.com/WilstonOreo/manifold-rs/commit/cba6b155f714a58777d7f0d45734aa1388265ec6) or vendored (i.e., added to the nixpkgs tree). Please read the [corresponding section in `pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/e8c7f3a3e9e17cda7299833ac8cdbd66d6f64f4a/pkgs/README.md#patches) on how to do either; it should provide sufficient guidance.
