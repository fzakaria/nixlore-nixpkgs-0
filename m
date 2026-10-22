From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Thu, 22 Oct 2026 12:38:20 +0000
Message-ID: <577286.rc4348391452@nixpkgs.nixlore.dev>
In-Reply-To: <577286.rc4348270831@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev> <577286.rc4348270831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#discussion_r4348391452
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-next-unwrapped/deepfilternet.nix b/pkgs/by-name/sa/sable-next-unwrapped/deepfilternet.nix
> @@ -0,0 +1,49 @@
> [...]
> +  inherit src version;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ nodejs-slim ];
> +
> +  env.NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";

It gives Node's `fetch` CA certificates in the sandbox; without them, downloading the assets fails with "unable to get local issuer certificate". Adding `cacert` to `nativeBuildInputs` does the same more simply (its setup hook sets `SSL_CERT_FILE`), so I've switched to that.
