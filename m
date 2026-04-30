From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb-surrealkv: init at 2.6.1
Date: Thu, 30 Apr 2026 09:05:02 +0000
Message-ID: <510806.rc3166801958@nixpkgs.nixlore.dev>
In-Reply-To: <510806.rc3107509746@nixpkgs.nixlore.dev>
References: <510806@nixpkgs.nixlore.dev> <510806.rc3107509746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510806#discussion_r3166801958
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
> @@ -21,19 +29,31 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  buildFeatures = [
> +    "allocator"
> +    "allocation-tracking"
> +    "http"
> +    "scripting"
> +    "storage-mem"
> +    "storage-surrealcs"
> +    "storage-surrealkv"

Done in 0678315e93cb. I added a comment above `storage-surrealkv` documenting that the default RocksDB-backed `pkgs.surrealdb` build keeps SurrealKV enabled to preserve upstream’s default storage feature set, and that it can be dropped later if `pkgs.surrealdb` is intentionally slimmed to RocksDB-only.
