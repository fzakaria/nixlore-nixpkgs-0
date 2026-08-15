From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Sat, 15 Aug 2026 18:25:34 +0000
Message-ID: <505419.rc3789973567@nixpkgs.nixlore.dev>
In-Reply-To: <505419.rc3785507499@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev> <505419.rc3785507499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#discussion_r3789973567
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyprland-schema/default.nix b/pkgs/development/python-modules/hyprland-schema/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "hyprland_schema" ];
> +
> +  # test_generate.py requires network access to fetch Hyprland source

turns out the network tests self-skip when offline (`requires_network` mark probes connectivity first), so the suite can just run in the sandbox - enabled it. also added `ruff` to nativeCheckInputs: `generate_schema.py` formats the emitted module with it and a test asserts the resulting quote style. didn't wire in our hyprland source - the fetch tests want the exact tag matching the baked `_data.py`, coupling this to our hyprland version sounds brittle. 148 passed, 2 skipped now.

*drafted with Claude Code (claude-fable-5)*
