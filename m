From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Mon, 06 Oct 2025 01:13:16 +0000
Message-ID: <448889.rc2404769760@nixpkgs.nixlore.dev>
In-Reply-To: <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2404769760
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,452 @@
> [...]
> +          WorkingDirectory = "/var/cache/librespeed";
> +          RuntimeDirectory = "librespeed";
> +          RuntimeDirectoryPreserve = true;
> +          StateDirectory = "librespeed";
> +          CacheDirectory = "librespeed";
> +          SyslogIdentifier = "librespeed";
> +
> +          ReadOnlyPaths = [ cfg.package ];

I am a bit confused by this line: is there some chroot stuff going on so that the package wouldn't already be visible to the service? It's in the nix store, so it should be readonly, right?
