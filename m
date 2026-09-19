From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zond: init at 0-unstable-2026-09-11
Date: Sat, 19 Sep 2026 16:28:34 +0000
Message-ID: <564968.rc4053812445@nixpkgs.nixlore.dev>
In-Reply-To: <564968.patch.9bbe92aa69cf@nixpkgs.nixlore.dev>
References: <564968@nixpkgs.nixlore.dev> <564968.patch.9bbe92aa69cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564968#discussion_r4053812445
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zond/package.nix b/pkgs/by-name/zo/zond/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ libpcap ];
> +
> +  checkFlagsArray = [
> +    # Test requires raw socket/packet capture
> +    "--skip=the_reason_flag_shows_the_packet_behind_a_verdict"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  __darwinAllowLocalNetworking = true;
  # Some tests fail in strict sandbox on darwin
  doCheck = !stdenv.hostPlatform.isDarwin;

  passthru.updateScript = nix-update-script { };
```
