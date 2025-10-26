From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: fix update script
Date: Sun, 26 Oct 2025 22:36:53 +0000
Message-ID: <453692.rc2464143887@nixpkgs.nixlore.dev>
In-Reply-To: <453692.rc2463321782@nixpkgs.nixlore.dev>
References: <453692@nixpkgs.nixlore.dev> <453692.rc2463321782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453692#discussion_r2464143887
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
> @@ -101,13 +102,16 @@ buildGoModule {
> [...]
> -    extraArgs = [
> -      "--subpackage"
> -      "memos-web"
> -      "--subpackage"
> -      "memos-protobuf-gen"
> -    ];
> +  passthru = {
> +    inherit memos-web memos-protobuf-gen;

Yes, according to someone in the know, nix-update can not update `outputHashe`. Maybe i will be able to find a better solution in the future.
