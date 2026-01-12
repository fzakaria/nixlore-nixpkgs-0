From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Mon, 12 Jan 2026 00:02:40 +0000
Message-ID: <475728.rc2680561883@nixpkgs.nixlore.dev>
In-Reply-To: <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2680561883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +  gtk3,
> +  gobject-introspection,
> +}:
> +
> +let
> +  libptrscanBinary = fetchzip {
> +    url = "https://github.com/kekeimiku/PointerSearcher-X/releases/download/v0.7.4-dylib/libptrscan_pince-x86_64-unknown-linux-gnu.tar.gz";
> +    hash = "sha256-aCfqWNRNbxTw0EhZmqJXCO8WsO6DxjR4CzPOVnrUnvQ=";

```suggestion
    name = "libptrscan";
    url = "https://github.com/kekeimiku/PointerSearcher-X/releases/download/v0.7.4-dylib/libptrscan_pince-x86_64-unknown-linux-gnu.tar.gz";
    hash = "sha256-aCfqWNRNbxTw0EhZmqJXCO8WsO6DxjR4CzPOVnrUnvQ=";
    meta = {
      licenses = [ lib.licenses.agpl3Plus ];
      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    };
```
I tested this locally and my config complained about it being none source.
