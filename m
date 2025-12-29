From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] json-tui: init at 1.4.1
Date: Mon, 29 Dec 2025 17:12:17 +0000
Message-ID: <475088.rc2651405850@nixpkgs.nixlore.dev>
In-Reply-To: <475088.patch.5ab97caa36ec@nixpkgs.nixlore.dev>
References: <475088@nixpkgs.nixlore.dev> <475088.patch.5ab97caa36ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475088#discussion_r2651405850
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-tui/package.nix b/pkgs/by-name/js/json-tui/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    (lib.cmakeBool "JSON_TUI_BUILD_TESTS" finalAttrs.doCheck)
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/ArthurSonzogni/json-tui";
> +    changelog = "https://github.com/ArthurSonzogni/json-tui/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    description = "JSON terminal UI made in C++";

Is this an executable program? If so, add `mainProgram` (and, if possible, `versionCheckHook` to `nativeInstallCheckInputs`).
