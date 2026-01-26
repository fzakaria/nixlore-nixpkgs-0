From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Mon, 26 Jan 2026 20:49:30 +0000
Message-ID: <482695.rc2729201790@nixpkgs.nixlore.dev>
In-Reply-To: <482695.rc2729173707@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.rc2729173707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2729201790
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinnacle/pinnacle-lua-config.nix b/pkgs/by-name/pi/pinnacle/pinnacle-lua-config.nix
> @@ -0,0 +1,14 @@
> [...]
> +  (removeAttrs args [ "lua-client-api" ])
> +  // {
> +    propagatedBuildInputs = [
> +      lua5_4
> +      lua-client-api
> +    ];
> +  }
> +)

we weren't exposing the pinnacle-client-api package as it's not published anywhere -- it lives in tree with the pinnacle server. furthermore, it needs protobuf files out of the server's source tree. I'm not sure how I would add it to `pkgs/development/lua-modules/generated-packages.nix` under those circumstances? the purpose of this function is to support config scripts that package themselves with a rocks file, presumably so they can attach other dependencies beyond the base set. this function is just a helper to accomplish that. the default mode of usage is to call the server binary with `pinnacle client`, which supplies an adequate lua environment if no further lua dependencies are required.
