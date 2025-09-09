From: "LowYieldFire" <LowYieldFire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 0.5.42 -> 0.5.47
Date: Tue, 09 Sep 2025 12:37:38 +0000
Message-ID: <441446.rc2333403648@nixpkgs.nixlore.dev>
In-Reply-To: <441446.rc2333358210@nixpkgs.nixlore.dev>
References: <441446@nixpkgs.nixlore.dev> <441446.rc2333358210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441446#discussion_r2333403648
X-GitHub-Login: LowYieldFire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unison-ucm/package.nix b/pkgs/by-name/un/unison-ucm/package.nix
> @@ -50,9 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    installPhase = ''
>      mkdir -p $out/{bin,lib}
> -    mv runtime $out/lib/runtime

Yes, the absence of the runtime was causing the build to fail. I considered wrapping that part of the script in a conditional that checked for the presence of the runtime directory, but decided against it for two reasons: i) it would leave code in the script that is currently not needed for the build and ii) there are currently no plans for the re-introduction of the runtime. With this in mind i made the decision to just remove it, since it can be easily re-introduced should the Unison team decide to pursue a native runtime again at some point in the future.
