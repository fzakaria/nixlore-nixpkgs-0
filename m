From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 03:37:52 +0000
Message-ID: <545814.rc3651664766@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3651605233@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3651605233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3651664766
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freenet-core/package.nix b/pkgs/by-name/fr/freenet-core/package.nix
> @@ -24,6 +24,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-n+Tj1zrCzAZ/7k+ZK9Wbw1L9xXZhkrOtGudZFvcDdPo=";
>  
> +  # No upstream fix exists yet; avoid embedding the build machine's wall-clock time.
> +  patches = [ ./use-source-date-epoch.patch ];

Thanks. I linked #4935 from the patch comment. I am keeping the patch in this PR for now because #545671 still has not incorporated it and this PR needs the package to keep the module and test self-contained. The package commits can be dropped if #545671 lands first.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
