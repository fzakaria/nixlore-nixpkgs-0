From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb-surrealkv: init at 2.6.1
Date: Mon, 20 Apr 2026 21:39:13 +0000
Message-ID: <510806.rc3113823690@nixpkgs.nixlore.dev>
In-Reply-To: <510806.rc3107509746@nixpkgs.nixlore.dev>
References: <510806@nixpkgs.nixlore.dev> <510806.rc3107509746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510806#discussion_r3113823690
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

Yes, intentionally for the compatibility side of this PR.

Before this refactor, `pkgs.surrealdb` was building with upstream default features, and in SurrealDB 2.6.1 those defaults include `storage-surrealkv`, `storage-surrealcs`, and `storage-rocksdb`.

So the shared package keeps `storage-surrealkv` enabled in the RocksDB-backed `pkgs.surrealdb` build to preserve current behavior, while `surrealdb-surrealkv` is the explicit variant that drops `storage-rocksdb`.

If we want to slim the stable `surrealdb` build as well, that would be a separate behavior change.
