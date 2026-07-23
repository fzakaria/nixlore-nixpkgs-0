From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby-terminal: init at 1.0.238
Date: Thu, 23 Jul 2026 13:23:45 +0000
Message-ID: <544039.rc3638426121@nixpkgs.nixlore.dev>
In-Reply-To: <544039.patch.6745a8f4381a@nixpkgs.nixlore.dev>
References: <544039@nixpkgs.nixlore.dev> <544039.patch.6745a8f4381a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544039#discussion_r3638426121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +  version = "1.0.230";
> +
> +  src = fetchurl {
> +    url =
> +      if stdenv.hostPlatform.system == "x86_64-linux" then
> +        "https://github.com/Eugeny/${pname}/releases/download/v${version}/${pname}-${version}-linux-x64.deb"
> +      else if stdenv.hostPlatform.system == "aarch64-linux" then
> +        "https://github.com/Eugeny/${pname}/releases/download/v${version}/${pname}-${version}-linux-arm64.deb"

Using pname like this is an anti pattern, please replace it with the literal string.
