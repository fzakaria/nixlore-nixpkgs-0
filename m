From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.231.2 -> 0.232.2
Date: Fri, 17 Apr 2026 18:51:34 +0000
Message-ID: <510555.rc3102579391@nixpkgs.nixlore.dev>
In-Reply-To: <510555.rc3099347887@nixpkgs.nixlore.dev>
References: <510555@nixpkgs.nixlore.dev> <510555.rc3099347887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510555#discussion_r3102579391
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -208,6 +212,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      bash script/generate-licenses
>    '';
>  
> +  preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    export LD_LIBRARY_PATH="${lib.makeLibraryPath [

The last `preCheck` worked:

```nix
  preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
    export LD_LIBRARY_PATH="${
      lib.makeLibraryPath (
        [
          livekit-libwebrtc
          stdenv.cc.cc.lib
        ]
        ++ finalAttrs.buildInputs
      )
    }''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  '';
 ```
 
 Your fix also worked (which is the nixpkgs-review you see below https://github.com/NixOS/nixpkgs/pull/510555#issuecomment-4270181616), if you want to go with your fix we keep it as is, thanks for your help!
