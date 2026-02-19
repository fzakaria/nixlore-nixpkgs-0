From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commet-chat: init at 0.4.2+hotfix.2
Date: Thu, 19 Feb 2026 09:06:12 +0000
Message-ID: <491888.c3925768489@nixpkgs.nixlore.dev>
In-Reply-To: <491888@nixpkgs.nixlore.dev>
References: <491888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491888#issuecomment-3925768489
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Noticed that `flutter_webrtc` part:
> 
> ```nix
> flutter_webrtc =
>   { version, src, ... }:
>   stdenv.mkDerivation {
>     pname = "flutter_webrtc";
>     inherit version src;
>     inherit (src) passthru;
> 
>     postPatch = ''
>       substituteInPlace third_party/CMakeLists.txt \
>         --replace-fail "\''${CMAKE_CURRENT_LIST_DIR}/downloads/libwebrtc.zip" ${libwebrtc}
>         ln -s ${libwebrtc} third_party/libwebrtc
>     '';
> 
>     installPhase = ''
>       runHook preInstall
> 
>       mkdir $out
>       cp -r ./* $out/
> 
>       runHook postInstall
>     '';
>   };
> ```
> 
> is pretty much a common fix among `fluffychat` and `plezy`. Perhaps some can make this globally in nixpkgs?

i'd only make it global if its something that many pkgs need and changes regularily
