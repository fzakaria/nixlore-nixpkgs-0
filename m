From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avm: init at 1.0.0
Date: Tue, 02 Jun 2026 21:27:06 +0000
Message-ID: <526548.rc3344528819@nixpkgs.nixlore.dev>
In-Reply-To: <526548.rc3343738724@nixpkgs.nixlore.dev>
References: <526548@nixpkgs.nixlore.dev> <526548.rc3343738724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526548#discussion_r3344528819
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avm/package.nix b/pkgs/by-name/av/avm/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    python3
> +    yasm
> +  ];
> +
> +  propagatedBuildInputs = lib.optional enableVmaf libvmaf;
> +  cmakeFlags = lib.optional enableVmaf (lib.cmakeFeature "CONFIG_TUNE_VMAF" "1");
> +
> +  postInstall = ''

it seems that there's no consensus on how to fix these cmake issues. Some packages modify cmake files, while others modify `CMAKE_INSTALL_<dir>` variables.
after further looking into the issue, i find that second option is cleaner, thanks for making me look though
