From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: fix readlink noise in shell initialization
Date: Wed, 04 Mar 2026 00:33:22 +0000
Message-ID: <492139.rc2881185360@nixpkgs.nixlore.dev>
In-Reply-To: <492139.patch.fe037c9bf11d@nixpkgs.nixlore.dev>
References: <492139@nixpkgs.nixlore.dev> <492139.patch.fe037c9bf11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492139#discussion_r2881185360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
> @@ -100,6 +100,17 @@ stdenv.mkDerivation rec {
> [...]
> +    # This ensures that the resulting .gcloud-wrapped binary contains the fix.
> +    GCLOUD_BIN="$out/google-cloud-sdk/bin/gcloud"
> +    if [ -f "$GCLOUD_BIN" ]; then
> +      substituteInPlace "$GCLOUD_BIN" \
> +        --replace-fail 'while _cloudsdk_link=$(readlink "$_cloudsdk_path")' 'while _cloudsdk_link=$(readlink "$_cloudsdk_path" 2>/dev/null)' \
> +        --replace-fail 'CLOUDSDK_ROOT_DIR=$(_cloudsdk_root_dir "$0")' 'CLOUDSDK_ROOT_DIR=$(realpath "$(dirname "$0")/..")'
> +    fi
> +    # --- FIX END ---

```suggestion
    # Resolve readlink noise in shell initialization
    # We patch the source script before wrapProgram renames it.
    # This ensures that the resulting .gcloud-wrapped binary contains the fix.
    substituteInPlace "$out/google-cloud-sdk/bin/gcloud" \
      --replace-fail 'while _cloudsdk_link=$(readlink "$_cloudsdk_path")' 'while _cloudsdk_link=$(readlink "$_cloudsdk_path" 2>/dev/null)' \
      --replace-fail 'CLOUDSDK_ROOT_DIR=$(_cloudsdk_root_dir "$0")' 'CLOUDSDK_ROOT_DIR=$(realpath "$(dirname "$0")/..")'
```
