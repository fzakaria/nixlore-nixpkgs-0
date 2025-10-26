From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: fix update script
Date: Sun, 26 Oct 2025 08:30:10 +0000
Message-ID: <453692.rc2463321782@nixpkgs.nixlore.dev>
In-Reply-To: <453692.patch.bb81a3859810@nixpkgs.nixlore.dev>
References: <453692@nixpkgs.nixlore.dev> <453692.patch.bb81a3859810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453692#discussion_r2463321782
X-GitHub-Login: eljamm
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

I don't think inheriting these 2 derivations in `passthru` is required for the update script. This said, the `outputHash` in `memos-protobuf-gen` doesn't seem to be updated, either way.
