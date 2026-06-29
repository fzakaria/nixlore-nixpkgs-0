From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add zstd flavored nixexprs tarballs
Date: Mon, 29 Jun 2026 14:56:58 +0000
Message-ID: <535272.rc3492629015@nixpkgs.nixlore.dev>
In-Reply-To: <535272.rc3475760385@nixpkgs.nixlore.dev>
References: <535272@nixpkgs.nixlore.dev> <535272.rc3475760385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535272#discussion_r3492629015
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-channel.nix b/nixos/lib/make-channel.nix
> @@ -32,6 +35,32 @@ pkgs.releaseTools.makeSourceTarball {
>      NIX_STATE_DIR=$TMPDIR nix-env -f ../$releaseName/default.nix -qaP --meta --show-trace --xml \* > /dev/null
>      cd ..
>      chmod -R u+w $releaseName
> -    tar cfJ $out/tarballs/$releaseName.tar.xz $releaseName
> +    XZ_OPT="-T0" tar \

While I don't agree with this rationale, how do you feel about adding a comment that this is intentionally breaking that contract? I feel like that could help to clear that up in the future and might even prevent folks from randomly copying that snippet into other places of nixpkgs.
