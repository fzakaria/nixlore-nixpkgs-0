From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qiskit*: unbreak, update, add maintainer
Date: Fri, 09 Oct 2026 21:23:25 +0000
Message-ID: <571099.rc4234660935@nixpkgs.nixlore.dev>
In-Reply-To: <571099.patch.97fa5ffb2d15@nixpkgs.nixlore.dev>
References: <571099@nixpkgs.nixlore.dev> <571099.patch.97fa5ffb2d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571099#discussion_r4234660935
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-finance/default.nix b/pkgs/development/python-modules/qiskit-finance/default.nix
> @@ -2,57 +2,74 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace requirements.txt --replace "pandas<1.4.0" "pandas"
> -  '';
> +  patches = [
> +    # Backport upstream's test and README migration to V2 primitives for Qiskit >= 2.0.
> +    # https://github.com/qiskit-community/qiskit-finance/pull/353
> +    (fetchpatch {
> +      url = "https://github.com/qiskit-community/qiskit-finance/commit/ae42cb8db871c0becf3572551cd4f4903861828b.patch";

this url seems to be unmerged and may end up 404'd. Please vendor the patch.
