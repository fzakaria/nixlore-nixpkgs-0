From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ciscoPacketTracer{7,8}: mark as vulnerable
Date: Wed, 29 Oct 2025 01:32:50 +0000
Message-ID: <456622.rc2471503621@nixpkgs.nixlore.dev>
In-Reply-To: <456622.patch.6cfa812ea117@nixpkgs.nixlore.dev>
References: <456622@nixpkgs.nixlore.dev> <456622.patch.6cfa812ea117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456622#discussion_r2471503621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
> @@ -145,5 +146,12 @@ stdenvNoCC.mkDerivation {
> [...]
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    knownVulnerabilities = [
> +      ''
> +        Cisco Packet Tracer 7 ships with qt5 qtwebengine.
> +
> +        ${lib.elemAt libsForQt5.qtwebengine.meta.knownVulnerabilities 0}
> +      ''
> +    ];

Actually why not
```suggestion
    ]
    ++ libsForQt5.qtwebengine.meta.knownVulnerabilities;
```
?
