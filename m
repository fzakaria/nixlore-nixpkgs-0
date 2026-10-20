From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorcraft: init at 0.17.0
Date: Tue, 20 Oct 2026 08:47:51 +0000
Message-ID: <571429.rc4323133795@nixpkgs.nixlore.dev>
In-Reply-To: <571429.rc4320273221@nixpkgs.nixlore.dev>
References: <571429@nixpkgs.nixlore.dev> <571429.rc4320273221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571429#discussion_r4323133795
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcraft/package.nix b/pkgs/by-name/ve/vectorcraft/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    "--package=vectorcraft"
> +    "--package=vectorcraft-cli"
> +  ];
> +
> +  # The `vectorcraft` crate runs live GPU tests; software rendering in CI is too slow.
> +  cargoTestFlags = [
> +    "--package=vectorcraft-cli"
> +  ];

I don’t think cuda hydra fits here. Vectorcraft uses wgpu/vulkan, not cuda. The cuda jobset is for packages with requiredSystemFeatures = [ "cuda" ]. I’ll keep cli-only tests for now unless we find a better way to run wgpu tests in CI.
