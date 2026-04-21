From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Tue, 21 Apr 2026 14:56:31 +0000
Message-ID: <509610.rc3118348781@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3118348781
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/autokuma.nix b/nixos/tests/autokuma.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    def check_static_monitor(e):
> +      return e["type"] == "http" and e["name"] == "uptime-kuma itself" and e["url"] == "http://localhost:3001/"
> +    assert bool(list(filter(check_static_monitor, monitors)))
> +
> +    def check_docker_monitor(e):
> +      return e["type"] == "http" and e["name"] == "dockertest" and e["url"] == "http://example.com/"
> +    assert bool(list(filter(check_docker_monitor, monitors)))

Add a descriptive error message.
```suggestion
    assert bool(list(filter(check_docker_monitor, monitors))), "dockertest is not monitored"
```
