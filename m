From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Thu, 19 Mar 2026 02:19:02 +0000
Message-ID: <472287.rc2957375357@nixpkgs.nixlore.dev>
In-Reply-To: <472287.patch.5c9949667461@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev> <472287.patch.5c9949667461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#discussion_r2957375357
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -111,7 +112,7 @@ lib.extendMkDerivation {
>            cargoDeps
>          else if cargoLock != null then
>            importCargoLock cargoLock
> -        else if args.cargoHash or null == null then
> +        else if cargoHash == null then

For my own understanding: we didn't put `cargoHash` in the `args` unpacking because then `functionArgs` in `extendMkDerivation` would be affected, right? (If my understanding is correct, can someone clarify why this behavior was desirable at the time?)
