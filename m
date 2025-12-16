From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audibleplanets: init at 1.2.3a
Date: Tue, 16 Dec 2025 10:58:15 +0000
Message-ID: <471030.rc2622802641@nixpkgs.nixlore.dev>
In-Reply-To: <471030.rc2622724586@nixpkgs.nixlore.dev>
References: <471030@nixpkgs.nixlore.dev> <471030.rc2622724586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471030#discussion_r2622802641
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audibleplanets/package.nix b/pkgs/by-name/au/audibleplanets/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +        (lib.optionalString buildLV2 "LV2")
> +      ];
> +    in
> +    ''
> +      substituteInPlace CMakeLists.txt \
> +        --replace-fail "juce::juce_recommended_lto_flags" "# Not enforcing lto" \
> +        --replace-fail "COPY_PLUGIN_AFTER_BUILD TRUE" "COPY_PLUGIN_AFTER_BUILD FALSE" \
> +        --replace-fail "set(FORMATS Standalone AU VST3 LV2)" "set(FORMATS ${formats})"

When I tested, it didn't work actually 😅 I guess some patching to CMakeLists.txt is needed anyway for build options to work correctly.
