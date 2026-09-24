From: "Sivecano" <Sivecano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Thu, 24 Sep 2026 09:04:01 +0000
Message-ID: <563730.rc4091797231@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4076293039@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4076293039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4091797231
X-GitHub-Login: Sivecano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  zigDeps = zig.fetchDeps {
> +    inherit (finalAttrs) src pname version;
> +    hash = "sha256-wvnECiDfK17uKGySe2SYEkpHL0RdRQTlS+b8zGw2F9g=";
> +  };
> +
> +  zigBuildFlags = [
> +    "-Dnotify=${boolToString withNotify}"
> +    "-Dstrip=${boolToString withDebug}"

this currently strips the debug information when withDebug is true. you want it do be the other way around.
