From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asapo-client: init at 25.03.0
Date: Thu, 18 Sep 2025 05:20:39 +0000
Message-ID: <443444.rc2357546669@nixpkgs.nixlore.dev>
In-Reply-To: <443444.rc2356577334@nixpkgs.nixlore.dev>
References: <443444@nixpkgs.nixlore.dev> <443444.rc2356577334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443444#discussion_r2357546669
X-GitHub-Login: pmiddend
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

Interesting question! Is there a policy in nixpkgs to do that?

I'd rather not. There are nine libraries in total. Some of them, spdlog for example, are in nixpkgs but asapo needs patching to work with the nixpkgs version. That seems like a lot of work.
