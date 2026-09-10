From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-security: init at 0.1.31
Date: Thu, 10 Sep 2026 22:51:18 +0000
Message-ID: <548525.rc3984193312@nixpkgs.nixlore.dev>
In-Reply-To: <548525.patch.73f75429dd63@nixpkgs.nixlore.dev>
References: <548525@nixpkgs.nixlore.dev> <548525.patch.73f75429dd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548525#discussion_r3984193312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-security/package.nix b/pkgs/by-name/co/codex-security/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  # The @napi-rs/canvas dependency ships prebuilt binaries for every
> +  # platform, including an Android arm64 build that links liblog.so from
> +  # the Android NDK. Android arm64 is AArch64, so on aarch64-linux this
> +  # binary matches the build target and autoPatchelfHook tries to patch it,
> +  # unlike on x86_64-linux where it is skipped for an architecture
> +  # mismatch. The binary is never used on any Linux host, so ignore its
> +  # otherwise unsatisfiable dependency.
> +  autoPatchelfIgnoreMissingDeps = [ "liblog.so" ];

Just rm those directories, also saves disk space
