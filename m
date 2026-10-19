From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] non-mixer-xt, non-timeline-xt: init at 2.0.15, 2.0.9
Date: Mon, 19 Oct 2026 20:09:52 +0000
Message-ID: <573844.rc4318333695@nixpkgs.nixlore.dev>
In-Reply-To: <573844.patch.f6706e1fa41f@nixpkgs.nixlore.dev>
References: <573844@nixpkgs.nixlore.dev> <573844.patch.f6706e1fa41f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573844#discussion_r4318333695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/non-mixer-xt/package.nix b/pkgs/by-name/no/non-mixer-xt/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  # Bundling Steinberg's VST3 SDK submodule just for this is unnecessary;
> +  # VST2/LV2/CLAP/LADSPA cover plugin needs without it.
> +  cmakeFlags = [
> +    (lib.cmakeBool "EnableVST3Support" false)
> +    (lib.cmakeBool "NativeOptimizations" false)
> +  ];
> +
> +  passthru.tests.help = runCommand "${finalAttrs.pname}-test-help" { } ''

Please use versionCheckHook
