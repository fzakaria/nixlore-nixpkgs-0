From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zz: speculatively try unpacking any file
Date: Tue, 13 Oct 2026 01:31:55 +0000
Message-ID: <566897.rc4253856486@nixpkgs.nixlore.dev>
In-Reply-To: <566897.patch.c9eec49812c9@nixpkgs.nixlore.dev>
References: <566897@nixpkgs.nixlore.dev> <566897.patch.c9eec49812c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566897#discussion_r4253856486
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
> @@ -165,16 +159,64 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    tests = {
> +      version = testers.testVersion {
> +        package = finalAttrs.finalPackage;
> +        command = "7zz --help";
> +      };
> +      # So dmg can be tested on Linux without
> +      # macos toolchains
> +      undmg = stdenv.mkDerivation {

(Observation, no action required) one additional invariant we could check is tarball behavior (skipping unpack / not leaving .tar behind).
