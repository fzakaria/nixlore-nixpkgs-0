From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Sat, 18 Apr 2026 22:22:35 +0000
Message-ID: <499230.rc3105927500@nixpkgs.nixlore.dev>
In-Reply-To: <499230.patch.9508002438eb@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.patch.9508002438eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3105927500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pdudaemon.nix b/nixos/tests/pdudaemon.nix
> @@ -0,0 +1,52 @@
> [...]
> +    ''
> +      with subtest("Wait for pdudaemon startup"):
> +          pdudaemonhost.start()
> +          pdudaemonhost.wait_for_unit("pdudaemon.service")
> +          pdudaemonhost.wait_for_open_port(16421)
> +          out = pdudaemonhost.succeed("systemctl cat pdudaemon.service")
> +          print(out)
> +          out = pdudaemonhost.succeed("curl 'http://localhost:16421/power/control/on?hostname=testpduhost&port=1'")

```suggestion
          print(pdudaemonhost.succeed("curl 'http://localhost:16421/power/control/on?hostname=testpduhost&port=1'"))
```
