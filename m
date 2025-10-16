From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Thu, 16 Oct 2025 14:46:36 +0000
Message-ID: <449760.rc2436301448@nixpkgs.nixlore.dev>
In-Reply-To: <449760.patch.c8fc22bc2aca@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev> <449760.patch.c8fc22bc2aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#discussion_r2436301448
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/darwin.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/darwin.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  # don't break code signing
> +  dontFixup = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/Applications
> +    mv Thunderbird*.app "$out/Applications/${passthru.applicationName}.app"
> +  '';

Why not write out the full name?

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/Applications
    mv Thunderbird*.app "$out/Applications/${passthru.applicationName}.app"
    runHook postInstall
  '';
```
