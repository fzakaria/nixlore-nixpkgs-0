From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: make hash platform-specific
Date: Tue, 27 Jan 2026 16:26:46 +0000
Message-ID: <484421.rc2732840242@nixpkgs.nixlore.dev>
In-Reply-To: <484421.rc2732821779@nixpkgs.nixlore.dev>
References: <484421@nixpkgs.nixlore.dev> <484421.rc2732821779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484421#discussion_r2732840242
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equibop/node-modules.nix b/pkgs/by-name/eq/equibop/node-modules.nix
> @@ -48,7 +48,13 @@ stdenvNoCC.mkDerivation {
> [...]
> -  outputHash = "sha256-YqUAP11oSxfKifa8QL4VXGCWV5xGG2+vk60f4NdIXIA=";
> +  outputHash =
> +    {
> +      x86_64-linux = "sha256-YqUAP11oSxfKifa8QL4VXGCWV5xGG2+vk60f4NdIXIA=";
> +      aarch64-linux = "sha256-q7adhMY95g5BCcoiCVIwCpnqJAidE4a2cxGOjuE2YDk=";
> +    }
> +    .${stdenvNoCC.hostPlatform.system}
> +      or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");

Sure, I don't have a strong opinion. I'll go ahead and remove it.
