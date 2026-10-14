From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] codelite: init at 18.5.0
Date: Wed, 14 Oct 2026 10:46:25 +0000
Message-ID: <570622.rc4269783711@nixpkgs.nixlore.dev>
In-Reply-To: <570622.rc4239386061@nixpkgs.nixlore.dev>
References: <570622@nixpkgs.nixlore.dev> <570622.rc4239386061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570622#discussion_r4269783711
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codelite/package.nix b/pkgs/by-name/co/codelite/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "eranif";
> +    repo = "codelite";
> +    tag = finalAttrs.version;
> +    hash = "sha256-77pUP/zozo24Tx+yR37FDYI+nzPDW7YXyvR9+4jCSyE=";
> +    fetchSubmodules = true;

There are 16 submodules,  most are small header-only libraries compiled directly into the build (dtl, LuaBridge, doctest, etc.), and `yaml-cpp` is hardcoded via `add_subdirectory`. Replacing `fetchSubmodules` with individual fetches is doable but would make the package quite long. 

Would it be acceptable to patch the build to use system `yaml-cpp` and drop the rest individually, or would you prefer I just list all fetches explicitly?
