From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Tue, 30 Dec 2025 11:52:07 +0000
Message-ID: <459230.rc2652846855@nixpkgs.nixlore.dev>
In-Reply-To: <459230.rc2650985574@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.rc2650985574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2652846855
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tableplus";
> +  version = "0.1.284";
> +
> +  src = fetchurl {
> +    url = "https://deb.tableplus.com/debian/22/pool/main/t/tableplus/tableplus_${finalAttrs.version}_amd64.deb";
> +    hash = "sha256-AxIeSsIDVDvSrbNckaLwu/Lu/EqK+DO/yZKIPqKYD7Y=";

> I assumed nix eval would have caught this

Unfortunately if something has a hash attached to it in nix, and it's already downloaded for you, it won't recheck it by default.
You can force this re-checking with `nix build -f . tableplus.src --rebuild` (or `nix-build -A tableplus.src --check` for the old CLI).
