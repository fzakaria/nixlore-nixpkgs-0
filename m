From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Wed, 07 Oct 2026 14:42:33 +0000
Message-ID: <537108.rc4208306451@nixpkgs.nixlore.dev>
In-Reply-To: <537108.rc4205531714@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev> <537108.rc4205531714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#discussion_r4208306451
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -86,6 +86,61 @@ cargoSetupPostPatchHook() {
> [...]
> +  export LIBGIT2_NO_VENDOR="1"
> +
> +  # https://github.com/sodiumoxide/sodiumoxide/blob/3057acb1a030ad86ed8892a223d64036ab5e8523/libsodium-sys/build.rs#L34
> +  export SODIUM_USE_PKG_CONFIG="1"
> +
> +  # https://github.com/rust-onig/rust-onig/blob/73e63eb3eea6d93d24a4aadf7fea580287750c7d/onig_sys/build.rs#L250
> +  export RUSTONIG_SYSTEM_LIBONIG="1"
> +

Very nice. I'll add those.
