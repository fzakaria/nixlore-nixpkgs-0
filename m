From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 03:55:14 +0000
Message-ID: <440052.rc2458701607@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457010833@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457010833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458701607
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/concourse.nix b/nixos/tests/concourse.nix
> @@ -0,0 +1,324 @@
> [...]
> +            auto-restart = false;
> +            tsa = {
> +              host = "${ip.server}:${toString serverTSAPort}";
> +              publicKey = "${tsa-host-key-pub}";
> +              workerPrivateKey = "${worker-key}";
> +            };
> +            runtime = {
> +              type = "containerd";

Yes. I'll delete the explicit setting from the test.
