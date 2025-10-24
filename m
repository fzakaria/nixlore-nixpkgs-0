From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 03:36:46 +0000
Message-ID: <440052.rc2458651696@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457004076@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457004076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458651696
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/concourse.nix b/nixos/tests/concourse.nix
> @@ -0,0 +1,324 @@
> [...]
> +          };
> +        };
> +        services = {
> +          openssh.enable = true;
> +          concourse.web = {
> +            enable = true;
> +            postgres = {
> +              inherit database password;

but this is communication between two machines, a client and a server. There is no way for the two servers to use the same unix domain socket.

If you're referring to the communication between concourse web and postgres, that already uses the socket by default. Vide https://concourse-ci.org/concourse-web.html
