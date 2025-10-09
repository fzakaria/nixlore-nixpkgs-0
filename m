From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Thu, 09 Oct 2025 17:11:29 +0000
Message-ID: <440513.rc2417422748@nixpkgs.nixlore.dev>
In-Reply-To: <440513.rc2404261339@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.rc2404261339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2417422748
X-GitHub-Login: pacien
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

Good catch.
I've added a remark in the documentation of the two options to mention that those paths should be added to the service's `serviceConfig.BindPaths` in that case.
I prefer mentioning it in the documentation instead of doing it implicitly because it is quite tricky to detect that condition automatically.
