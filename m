From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 3.7.2 -> 3.8.0
Date: Fri, 05 Dec 2025 09:55:57 +0000
Message-ID: <468042.rc2592077008@nixpkgs.nixlore.dev>
In-Reply-To: <468042.patch.f97638b9d722@nixpkgs.nixlore.dev>
References: <468042@nixpkgs.nixlore.dev> <468042.patch.f97638b9d722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468042#discussion_r2592077008
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
> @@ -129,19 +128,23 @@ buildGoModule (finalAttrs: {
>    # Test mock data uses 64 bit data without an explicit (u)int64
>    doCheck = !(stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.parsed.cpu.bits < 64);
> 
> -  checkFlags = lib.optionals stdenv.hostPlatform.isAarch64 [
> +  checkFlags = [
> +    "-skip=TestBlockRanges"

Can you please add a comment explaining why we are skipping this test?
