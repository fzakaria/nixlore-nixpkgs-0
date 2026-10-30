From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix H.264 stream decoding on Linux
Date: Fri, 30 Oct 2026 19:36:12 +0000
Message-ID: <581099.rc4427766091@nixpkgs.nixlore.dev>
In-Reply-To: <581099.patch.c894d03002a6@nixpkgs.nixlore.dev>
References: <581099@nixpkgs.nixlore.dev> <581099.patch.c894d03002a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581099#discussion_r4427766091
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
> @@ -225,6 +225,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      mkdir -p $out/opt/${binaryName}/modules/discord_krisp/KMS/logs
>  
> +    # The web client only keeps OpenH264 2.7.0; names must stay the same length
> +    sed -i 's/libopenh264-2\.5\.1-linux64\.7\.so/libopenh264-2.7.0-linux64.8.so/g' \

This hard fails if no match right? I think substititeInPlace here would be simpler?
