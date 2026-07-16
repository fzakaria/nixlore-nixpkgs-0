From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.9.0 -> 0.10.0
Date: Thu, 16 Jul 2026 19:41:13 +0000
Message-ID: <542684.rc3598429445@nixpkgs.nixlore.dev>
In-Reply-To: <542684.patch.64ee01bd9a8a@nixpkgs.nixlore.dev>
References: <542684@nixpkgs.nixlore.dev> <542684.patch.64ee01bd9a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542684#discussion_r3598429445
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -44,19 +44,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  cargoHash = "sha256-69FjH+cXaqsviDUlAGnkPrvxKVq0w3LXDwgEraoaEGA=";
> +  cargoHash = "sha256-so8Q2Xx5XRQBB7RvD3muciPIUryW75AN5L98EnXJLMY=";
>  
>    env.RUSTY_V8_ARCHIVE = librustyV8;
>  
> +  checkFlags = [
> +    "--skip=cover::tests::subsonic_track_without_cover_path_falls_back_to_getcoverart"

You can fix this by setting `env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";` or/and putting `cacert` in `nativeCheckInputs depending on how the build uses the certs.
