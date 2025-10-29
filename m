From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ciscoPacketTracer{7,8}: mark as vulnerable
Date: Wed, 29 Oct 2025 01:51:04 +0000
Message-ID: <456622.rc2471522746@nixpkgs.nixlore.dev>
In-Reply-To: <456622.rc2471503621@nixpkgs.nixlore.dev>
References: <456622@nixpkgs.nixlore.dev> <456622.rc2471503621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456622#discussion_r2471522746
X-GitHub-Login: gepbird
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

Because it would list those vulnerabilities as separate entries, when they are just one:

```
       Known issues:                                                                                                                                                                                              
        - Cisco Packet Tracer 8 ships with qt5 qtwebengine.                                                                                                                                                       
                                                                                                                                                                                                                  
        - qt5 qtwebengine is unmaintained upstream since april 2025.                                                                                                                                              
       It is based on chromium 87.0.4280.144, and supposedly patched up to 135.0.7049.95 which is outdated.                                                                                                       
                                                                                                                                                                                                                  
       Security issues are frequently discovered in chromium.                                                                                                                                                     
       The following list of CVEs was fixed in the life cycle of chromium 138 and likely also affects qtwebengine:                                                                                                
       - CVE-2025-8879                                                                                                                                                                                            
       - CVE-2025-8880
       ...
```

It seems more logical to put them in one, but if this is preferred I'm happy to change it.
