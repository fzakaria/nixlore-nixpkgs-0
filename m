From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellium-desktop: init at 0-unstable-2026-07-23
Date: Wed, 19 Aug 2026 02:51:10 +0000
Message-ID: <546102.rc3809689357@nixpkgs.nixlore.dev>
In-Reply-To: <546102.patch.f363f38c1fca@nixpkgs.nixlore.dev>
References: <546102@nixpkgs.nixlore.dev> <546102.patch.f363f38c1fca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546102#discussion_r3809689357
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellium-desktop/package.nix b/pkgs/by-name/je/jellium-desktop/package.nix
> @@ -0,0 +1,235 @@
> [...]
> +let
> +  cefBase = cef-binary.override {
> +    version = "150.0.10";
> +    gitRevision = "8042e43";
> +    chromiumVersion = "150.0.7871.101";
> +
> +    srcHashes = {
> +      x86_64-linux = "sha256-bB1Ike84huPM9l0JKI2DBOP343JKR8kyk+K9Y+dlKOQ=";

```console
nix store prefetch-file --json "https://cef-builds.spotifycdn.com/cef_binary_150.0.10+g8042e43+chromium-150.0.7871.101_linuxarm64_minimal.tar.bz2"
{
  "hash": "sha256-+5U2KskaH3GuaoyLpNBkHK0IN1kExOfdHMPO67Gi2HU=",
  "storePath": "/nix/store/nwnkaw7p7bvw6ljks6gla5mg43cl824c-cef_binary_150.0.10+g8042e43+chromium-150.0.7871.101_linuxarm64_minimal.tar.bz2"
}
```

```suggestion
      x86_64-linux = "sha256-bB1Ike84huPM9l0JKI2DBOP343JKR8kyk+K9Y+dlKOQ=";
      aarch64-linux = "sha256-+5U2KskaH3GuaoyLpNBkHK0IN1kExOfdHMPO67Gi2HU=";
```
