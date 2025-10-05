From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Sun, 05 Oct 2025 03:57:07 +0000
Message-ID: <440513.rc2404261339@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.46541bf20247@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.46541bf20247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2404261339
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/otterwiki.nix b/nixos/modules/services/web-apps/otterwiki.nix
> @@ -0,0 +1,167 @@
> [...]
> +        StateDirectory = inst.process.unit;
> +
> +        StateDirectoryMode = "0700";
> +        UMask = "0077";
> +
> +        TemporaryFileSystem = [ "/:ro" ];
> +        BindPaths = [ ];
> +        BindReadOnlyPaths = [ "/nix/store" ];

What happens if you change `repository` or `databaseUri` to point at directories, databases or sockets outside of `/var/lib/${init}`? The current setup seems like it would fail due to being read-only, but I might be reading it wrong.
