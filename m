From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meshtasticd: build from source, nixos/meshtastic: init
Date: Tue, 02 Dec 2025 18:46:38 +0000
Message-ID: <466509.rc2582429976@nixpkgs.nixlore.dev>
In-Reply-To: <466509.rc2582290715@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev> <466509.rc2582290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509#discussion_r2582429976
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshtasticd/package.nix b/pkgs/by-name/me/meshtasticd/package.nix
> @@ -1,88 +1,164 @@
> [...]
>    nativeBuildInputs = [
> -    autoPatchelfHook
> -    dpkg
> +    libarchive
> +    pkg-config
> +    (platformio-core.overridePythonAttrs (oldAttrs: {
> +      dependencies = oldAttrs.dependencies ++ [
> +        python3Packages.grpcio-tools

This has been advised by the Meshtastic's lead develop (@vidplace7) during a live presentation yesterday where I presented the work done in this PR.

Without this, there's a non-blocking error during the build, at the very early stage.

https://github.com/user-attachments/assets/0466dd2d-88b6-4c85-8cbd-7b6356d98c4a
