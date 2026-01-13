From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Tue, 13 Jan 2026 22:44:04 +0000
Message-ID: <470035.rc2688359992@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2687831317@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2687831317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2688359992
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,350 @@
> [...]
> +  nativeCpuSupport ? true,
> +  enableManpages ? true,
> +}:
> +let
> +  version = "unstable-2025-11-14";
> +  date = "20251114";
> +  llvmMajorVersion = "22";
> +  src = fetchFromGitHub {

I refactored it to use `makeScope` in `package.nix` and pass `version`/`src`/`date` via that.
This way overriding should be much simpler, as that bypasses the wrapper.
