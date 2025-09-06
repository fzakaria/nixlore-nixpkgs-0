From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightway: init at 0-unstable-2025-09-04
Date: Sat, 06 Sep 2025 10:44:44 +0000
Message-ID: <440535.rc2326891239@nixpkgs.nixlore.dev>
In-Reply-To: <440535@nixpkgs.nixlore.dev>
References: <440535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440535#discussion_r2326891239
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightway-client/package.nix b/pkgs/by-name/li/lightway-client/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lightway-client";
> +  version = "0-unstable-2025-09-04";
> +
> +  src = fetchFromGitHub {

Both client and server use the same source, and most of the time is actually spent compiling the lightway-core crate. Maybe it's ok to have both as one package. I checked the binary sizes, it should even be fine to put them in the same output.
