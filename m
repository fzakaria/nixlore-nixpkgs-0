From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Tue, 07 Apr 2026 23:04:47 +0000
Message-ID: <501051.rc3048320631@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3037094620@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3037094620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3048320631
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/yamtrack.nix b/nixos/tests/web-apps/yamtrack.nix
> @@ -0,0 +1,33 @@
> [...]
> +      machine.wait_for_open_port(80) # nginx
> +
> +      res = machine.succeed("curl http://localhost -L")
> +      assert "Yamtrack" in res
> +
> +      res = machine.succeed("curl http://localhost/static/css/main.css")
> +      assert "font-family" in res
> +  '';

Are you referring to the asserts? Which test helpers should I use? This seems pretty similar to what I saw done in other tests. And looking for the string to be contained in the response is the simplest way I see to make sure that the correct data is returned.
