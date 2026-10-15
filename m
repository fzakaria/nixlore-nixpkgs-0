From: "averms" <averms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samurai: fix darwin build by clearing LDLIBS
Date: Thu, 15 Oct 2026 21:44:19 +0000
Message-ID: <573015.rc4288590868@nixpkgs.nixlore.dev>
In-Reply-To: <573015.patch.1eabdfdbfd34@nixpkgs.nixlore.dev>
References: <573015@nixpkgs.nixlore.dev> <573015.patch.1eabdfdbfd34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573015#discussion_r4288590868
X-GitHub-Login: averms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samurai/package.nix b/pkgs/by-name/sa/samurai/package.nix
> @@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
>    makeFlags = [
>      "DESTDIR="
>      "PREFIX=${placeholder "out"}"
> +  ]
> +  ++ lib.optionals stdenv.targetPlatform.isDarwin [

should this technically be `stdenv.hostPlatform.isDarwin`?

source: https://nixos.org/manual/nixpkgs/stable/#ssec-cross-platform-parameters
