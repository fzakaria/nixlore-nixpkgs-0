From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libhsts: fix build with gettext 0.25.0, adopt; wget2: fix build with gettext 0.25.0
Date: Tue, 29 Jul 2025 05:33:54 +0000
Message-ID: <429170.rc2238578367@nixpkgs.nixlore.dev>
In-Reply-To: <429170.patch.483a4853a57d@nixpkgs.nixlore.dev>
References: <429170@nixpkgs.nixlore.dev> <429170.patch.483a4853a57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429170#discussion_r2238578367
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhsts/package.nix b/pkgs/by-name/li/libhsts/package.nix
> @@ -2,37 +2,48 @@
> [...]
> +    runCommand "transport_security_state_static.json"
> +      {
> +        nativeBuildInputs = [ zstd ];
> +      }
> +      ''
> +        tar -xvf ${chromium.passthru.browser.chromiumDeps.src} ./net/http/transport_security_state_static.json
> +        cp ./net/http/transport_security_state_static.json $out
> +        sed -i '/^ *\/\/.*$/d' $out

```
building '/nix/store/i9yk3ma2p58aqqrq8qm983fkj6ivglyb-transport_security_state_static.json.drv'...
transport_security_state_static.json> ./net/http/transport_security_state_static.json
transport_security_state_static.json> sed: couldn't open temporary file /nix/store/sedeb5MFY: Operation not permitted
```

on macos
