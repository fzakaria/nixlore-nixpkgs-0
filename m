From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antec-flux-pro-display: init at 1.0
Date: Thu, 23 Oct 2025 16:29:45 +0000
Message-ID: <454768.rc2455921037@nixpkgs.nixlore.dev>
In-Reply-To: <454768.patch.cc7882e92261@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev> <454768.patch.cc7882e92261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768#discussion_r2455921037
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/antec.nix b/nixos/modules/hardware/antec.nix
> @@ -0,0 +1,84 @@
> [...]
> +        ProtectHome = "read-only";
> +        PrivateTmp = "true";
> +        NoNewPrivileges = "true";
> +        MemoryDenyWriteExecute = "true";
> +        RestrictRealtime = "true";
> +
> +        LimitNOFILE = "1024";
> +        MemoryMax = "128M";

You are absolutely certain this service will never use more than 128M, and if it does it's a memory leak?
