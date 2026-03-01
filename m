From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pyroscope: init
Date: Sun, 01 Mar 2026 05:19:08 +0000
Message-ID: <434658.rc2868445608@nixpkgs.nixlore.dev>
In-Reply-To: <434658.rc2766372270@nixpkgs.nixlore.dev>
References: <434658@nixpkgs.nixlore.dev> <434658.rc2766372270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434658#discussion_r2868445608
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pyroscope.nix b/nixos/tests/pyroscope.nix
> @@ -0,0 +1,18 @@
> [...]
> +      services.pyroscope.enable = true;
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("pyroscope.service")
> +    machine.wait_for_open_port(4040)
> +    machine.succeed("curl --fail http://localhost:4040/")
> +  '';

In my opinion, a basic test to see if the service starts up, listens and responds to requests is better than nothing. It can always be extended later. That being said, your PR remaining open for months while getting hit with contradicting drive-by nitpicks is part of the authenticTM nixpkgsTM experienceTM.
