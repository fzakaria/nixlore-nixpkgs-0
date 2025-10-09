From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acc: fix build with cmake 4
Date: Thu, 09 Oct 2025 07:23:14 +0000
Message-ID: <449710.rc2415813939@nixpkgs.nixlore.dev>
In-Reply-To: <449710.patch.f97e0e3bd75e@nixpkgs.nixlore.dev>
References: <449710@nixpkgs.nixlore.dev> <449710.patch.f97e0e3bd75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449710#discussion_r2415813939
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acc/package.nix b/pkgs/by-name/ac/acc/package.nix
> @@ -18,6 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (fetchpatch {
> +      name = "cmake-fix-1";
> +      url = "https://github.com/ZDoom/acc/commit/a0e7d2437c7f66a2b973537c2e854e2b91cd9c4c.patch";
> +      hash = "sha256-n+YctiUFYbv6u3ixB5wTsT8KBmearECoUtC74OpoG6c=";
> +    })
> +    (fetchpatch {
> +      name = "cmake-fix-2";
> +      url = "https://github.com/ZDoom/acc/commit/df6a2735acccad9131ce73fa07506445cfe69ec2.patch";

```suggestion
      url = "https://github.com/ZDoom/acc/commit/df6a2735acccad9131ce73fa07506445cfe69ec2.patch?full_index=1";
```
 As per point 2.1 of #445447:
 > Don't forget to add ?full_index=1 to github patch fetching.
