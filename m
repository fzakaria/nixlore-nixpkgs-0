From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vicinae:_0.16.8_=E2=86=92_0.16.10,_fix_build_wi?= =?utf-8?q?th_strictDeps?=
Date: Mon, 24 Nov 2025 15:57:52 +0000
Message-ID: <464457.rc2556849869@nixpkgs.nixlore.dev>
In-Reply-To: <464457.rc2554605163@nixpkgs.nixlore.dev>
References: <464457@nixpkgs.nixlore.dev> <464457.rc2554605163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464457#discussion_r2556849869
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -59,8 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    abseil-cpp
>      cmark-gfm
> -    grpc-tools

Spoke to the maintainer in the Vicinae Discord. It was apparently originally included as a way to get a protobuf compiler, which is superseded by having `protobuf` available directly in both `nativeBuildInputs` and `buildInputs`. He says that so long as the project compiles (which this does), we should be fine to remove it.

Full chat logs
dawnofmidnight: I was planning to remove the grpc-tools dependency in nixpkgs (see https://github.com/NixOS/nixpkgs/pull/464457) because it doesn't seem like it's being used, but I wanted to check with you. It was originally included in `nix/vicinae.nix` inside Vicinae for some reason, but I can't figure out why. Is it being used in some way?
dawnofmidnight: (the upstream for grpc-tools being https://github.com/grpc/grpc-node/tree/master/packages/grpc-tools)
aurelle: probably because it distributes protoc, the protobuf compiler, which is required to build the project
dawnofmidnight: ah hm, we get protobuf directly
aurelle: there is the protobuf library in use at runtime and the protobuf compiler (protoc)
aurelle: they are not always under the same package
aurelle: not sure for nix
dawnofmidnight: better question, then: what would i have to do to check if removing it breaks things?
dawnofmidnight: it compiles and runs fine, but is there any specific feature that would break or should i assume it's fine?
aurelle: oh in that case, then it's probably not needed
dawnofmidnight: the derivation in nixpkgs currently has protobuf available as both a build time and a runtime dep because it doesn't compile otherwise
aurelle: if the project compiles then it's all good
dawnofmidnight: wonderful, thank you!

(we got permission to post it here)
