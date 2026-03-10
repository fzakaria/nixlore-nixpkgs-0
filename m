From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: Adjust stdenv.*Platform.rust.rustcTargetSpec for ELFv2 glibc ppc64
Date: Tue, 10 Mar 2026 10:52:14 +0000
Message-ID: <493084.rc2910910623@nixpkgs.nixlore.dev>
In-Reply-To: <493084.rc2905274387@nixpkgs.nixlore.dev>
References: <493084@nixpkgs.nixlore.dev> <493084.rc2905274387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493084#discussion_r2910910623
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -23,9 +23,11 @@ rec {
>  
>    ppc64-elfv1 = {
>      config = "powerpc64-unknown-linux-gnuabielfv1";
> +    rust.rustcTargetSpec = "powerpc64-unknown-linux-gnu";
>    };
>    ppc64-elfv2 = {
>      config = "powerpc64-unknown-linux-gnuabielfv2";
> +    rust.rustcTargetSpec = "${./rustcTargetSpecs}/powerpc64-unknown-linux-gnuabielfv2/powerpc64-unknown-linux-gnu.json";

Directory name changed to lowercase and hyphens, and switched to `"${./rustc-target-specs/powerpc64-unknown-linux-gnuabielfv2}/powerpc64-unknown-linux-gnu.json"`.
