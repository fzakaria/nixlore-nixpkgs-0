From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Fri, 25 Sep 2026 22:24:42 +0000
Message-ID: <563730.rc4109113594@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4076293039@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4076293039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4109113594
X-GitHub-Login: OulipianSummer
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

Ah, now I understand. Thanks for pointing that out. To avoid confusion, I've renamed the variabled to "withStripDebug" and toggled the default to true, so now it actually does what it says on the tin.
