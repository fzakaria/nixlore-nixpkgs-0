From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: init at 1.6.0
Date: Sat, 25 Jul 2026 05:14:46 +0000
Message-ID: <545231.rc3649524878@nixpkgs.nixlore.dev>
In-Reply-To: <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev> <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231#discussion_r3649524878
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dms-greeter/package.nix b/pkgs/by-name/dm/dms-greeter/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    repo = "dank-qml-common";
> +    inherit (info.dank-qml-common) rev hash;
> +  };
> +in
> +
> +buildGoModule {
> +  pname = "dms-greeter";
> +  version = "${info.dms.version}-unstable-${info.dms-greeter.date}";

Historically, we always kept the Nixpkgs version of DMS packages the **stable** version of them, offering users the unstable version in the upstream flake if needed. I know it's because `dms-greeter` package has currently no releases, but I'd rather to wait for it to have a stable version before getting it to Nixpkgs.
