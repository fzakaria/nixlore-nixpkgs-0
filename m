From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: init at 0.3.1
Date: Sat, 13 Jun 2026 15:52:58 +0000
Message-ID: <531390.rc3408202801@nixpkgs.nixlore.dev>
In-Reply-To: <531390.patch.023cd6adce56@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev> <531390.patch.023cd6adce56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390#discussion_r3408202801
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ergohaven-entropy";
> +  version = "1.13.151";
> +  __structuredAttrs = true;
> +
> +  # TODO: switch back to ergohaven/entropy once upstream provides Cargo.lock and tags
> +  src = fetchFromGitHub {
> +    owner = "geekiot-hub";

Instead of using a fork, we generally prefer to pin against a revision and incorporate the lockfile within Nixpkgs itself. I see you've put in a lockfile PR upstream -- have you also asked about version tagging?
