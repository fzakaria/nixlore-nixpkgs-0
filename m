From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asapo-client: init at 25.03.0
Date: Fri, 24 Oct 2025 06:09:56 +0000
Message-ID: <443444.rc2459001308@nixpkgs.nixlore.dev>
In-Reply-To: <443444.rc2356577334@nixpkgs.nixlore.dev>
References: <443444@nixpkgs.nixlore.dev> <443444.rc2356577334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443444#discussion_r2459001308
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

You know what, I've never thought about it that way, but you're right. I think putting asapo-client directly in nixpkgs is not sensible right now as maintaining compatibility with (often very recent) nixpkgs package versions is too difficult. Thank you so much for the review though!
