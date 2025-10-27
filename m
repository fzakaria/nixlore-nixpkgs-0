From: "VasiliyS" <VasiliyS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: simplifiy generic builder and overriding
Date: Mon, 27 Oct 2025 15:55:44 +0000
Message-ID: <453635.c3452049451@nixpkgs.nixlore.dev>
In-Reply-To: <453635@nixpkgs.nixlore.dev>
References: <453635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453635#issuecomment-3452049451
X-GitHub-Login: VasiliyS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens  - question. I used to just use `override` on the `elixir` attribute to set `version` and `sha256` parameters. It doesn't work anymore.

So I have to do something like this now:

```nix
{pkgs, ...}:
let 
	erlang_28 = pkgs.beam.interpreters.erlang_28;
	# .override {
	# 	version = "28.0.1";
	# 	sha256 = "sha256-PwogI+HfRXy5M7Xn/KyDjm5vUquTBoGxliSV0A2AwSA=";
	# };
 	elixir = import "${pkgs.path}/pkgs/development/interpreters/elixir/generic-builder.nix" {
		version = "1.19.1";
  		hash =  "sha256-0rJx1BoJGDS0FsXyngBfQL3LhhNZvwh+TLQZjqOPFQw=";
		minimumOTPVersion = "26";
  		maximumOTPVersion = "28";
	};
in
	# (pkgs.beam.packagesWith erlang_28).elixir.override {
	# 	version = "1.19.1";
	# 	sha256  = "sha256-0rJx1BoJGDS0FsXyngBfQL3LhhNZvwh+TLQZjqOPFQw=";
	# }
    pkgs.callPackage elixir { erlang = erlang_28; debugInfo = true; }
```

Is there an easier way to customize the packages?
