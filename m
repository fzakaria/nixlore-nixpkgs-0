From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.clr: add impureTest that runs openctl-cts test_basic
Date: Wed, 11 Mar 2026 19:05:53 +0000
Message-ID: <498984.rc2920390524@nixpkgs.nixlore.dev>
In-Reply-To: <498984.patch.4f3546d64b63@nixpkgs.nixlore.dev>
References: <498984@nixpkgs.nixlore.dev> <498984.patch.4f3546d64b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498984#discussion_r2920390524
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/clr/test-opencl-cts.nix b/pkgs/development/rocm-modules/clr/test-opencl-cts.nix
> @@ -0,0 +1,28 @@
> [...]
> +    "/dev/kfd"
> +  ];
> +
> +  nativeBuildInputs = [ opencl-cts ];
> +  OCL_ICD_VENDORS = "${clr.icd}/etc/OpenCL/vendors";
> +
> +  testScript = ''
> +    test_basic arraycopy arrayreadwrite astype barrier vector_swizzle work_item_functions

Running all of `test_basic` takes 5ever so I cut this down to a subset that stood out to me as a smoketest.
