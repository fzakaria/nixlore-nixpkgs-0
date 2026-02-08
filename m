From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 10:23:12 +0000
Message-ID: <487045.rc2779095681@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2779081213@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2779081213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2779095681
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
> @@ -52,6 +33,110 @@ stdenv.mkDerivation {
> [...]
> +
> +  cmakeGenerator = "Ninja";
> +  cmakeBuildType = "Release";
> +  enableParallelBuilding = true;
> +
> +  cmakeFlags = [
> +    "-DCMAKE_CXX_FLAGS=-m32"
> +    "-DCMAKE_C_FLAGS=-m32"

OK so more upstream holding cmake horribly wrong. The -m32 flags should be set in the upstream cmake targets if they're intentionally compiling 32-bit code on a 64-bit host (which they are).
