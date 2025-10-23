From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asapo-client: init at 25.03.0
Date: Thu, 23 Oct 2025 18:46:27 +0000
Message-ID: <443444.rc2456734155@nixpkgs.nixlore.dev>
In-Reply-To: <443444.rc2356577334@nixpkgs.nixlore.dev>
References: <443444@nixpkgs.nixlore.dev> <443444.rc2356577334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443444#discussion_r2456734155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asapo-client/package.nix b/pkgs/by-name/as/asapo-client/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  cmakeFlags = [
> +    "-DBUILD_PYTHON=OFF"
> +    "-DBUILD_CLIENTS_ONLY=ON"
> +  ];
> +
> +  patches = [ ./remove-git.patch ];
> +
> +  # The bundled rapidjson doesn't compile with gcc-14 and higher.

Yep, we are a distro and want to use as little as possible vendored things.

I think spdlog is not critical but anything crypto or untrusted input parsing must definitely be devendored.
