From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brokkr-flash: init at 2.5.0
Date: Thu, 10 Sep 2026 13:41:54 +0000
Message-ID: <557450.rc3979681749@nixpkgs.nixlore.dev>
In-Reply-To: <557450.rc3979565720@nixpkgs.nixlore.dev>
References: <557450@nixpkgs.nixlore.dev> <557450.rc3979565720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557450#discussion_r3979681749
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brokkr-flash/package.nix b/pkgs/by-name/br/brokkr-flash/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  };
> +  fmtSrc = fetchFromGitHub {
> +    owner = "fmtlib";
> +    repo = "fmt";
> +    tag = "12.1.0";
> +    hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
> +  };
> +in

Not really, since these libraries are pinned in the CMakeLists.txt file and using a newer version might break compilation (this was the case with fmtlib from nixpkgs)

https://github.com/Gabriel2392/brokkr-flash/blob/v2.4.8/CMakeLists.txt#L11-L40
