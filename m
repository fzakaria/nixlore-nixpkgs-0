From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 03:38:40 +0000
Message-ID: <440052.rc2458656364@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457006486@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457006486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458656364
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/concourse.nix b/nixos/tests/concourse.nix
> @@ -0,0 +1,324 @@
> [...]
> +              user = username;
> +            };
> +            autoRestart = false;
> +            network.bindPort = serverPort;
> +            sessionSigningKey = "${session-signing-key}";
> +            tsa = {
> +              bindIP = "0.0.0.0";
> +              bindPort = serverTSAPort;

The port here is synchronized between the client and server, so it is explicitly supplied. I'll delete the `bindIP` here since it already defaults to `0.0.0.0`.
