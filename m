From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-binstall: 1.15.7 -> 1.15.9, fix CVE-2025-62518, add versionCheckHook
Date: Fri, 24 Oct 2025 19:09:53 +0000
Message-ID: <455310.rc2461714618@nixpkgs.nixlore.dev>
In-Reply-To: <455310.rc2461681031@nixpkgs.nixlore.dev>
References: <455310@nixpkgs.nixlore.dev> <455310.rc2461681031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455310#discussion_r2461714618
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-binstall/package.nix b/pkgs/by-name/ca/cargo-binstall/package.nix
> @@ -1,25 +1,35 @@
> [...]
> +    hash = "sha256-Veus7CAjnmBwHFL9/AS0EJe362HhenKBaETwwLNLn68=";
>    };
>  
> -  cargoHash = "sha256-a9X8L4AZWhlcQ5lVo0I1GL2wpCjOClNuZLy+GwHJDcA=";
> +  cargoPatches = [
> +    (fetchpatch2 {
> +      name = "CVE-2025-62518-fix";
> +      url = "https://github.com/cargo-bins/cargo-binstall/commit/f79baa6f399256d19c79efb8e885ae5b3e2e6482.patch?full_index=1";

I was counting on a response from upstream first 😄 PR history shows it's still quite active.
Shall we give it until Wednesday for a timely response, then vendor the patch?
