From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: fix update script
Date: Sun, 26 Oct 2025 06:31:53 +0000
Message-ID: <453692.rc2463218050@nixpkgs.nixlore.dev>
In-Reply-To: <453692.patch.bb81a3859810@nixpkgs.nixlore.dev>
References: <453692@nixpkgs.nixlore.dev> <453692.patch.bb81a3859810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453692#discussion_r2463218050
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
> @@ -24,6 +24,7 @@ let
>  
>    memos-protobuf-gen = stdenvNoCC.mkDerivation {
>      name = "memos-protobuf-gen";
> +    pname = "memos-protobuf-gen";
>      inherit src;

I don't think it's recommended to use the `name` attribute anymore. Instead, we can do:

```suggestion
    pname = "memos-protobuf-gen";
    inherit version src;
```
