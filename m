From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Mon, 25 May 2026 07:57:52 +0000
Message-ID: <512046.rc3296826090@nixpkgs.nixlore.dev>
In-Reply-To: <512046.patch.4b07f5f523c6@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.patch.4b07f5f523c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3296826090
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/funkwhale/default.nix b/nixos/tests/web-apps/funkwhale/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    machine.wait_for_unit("funkwhale-server.service")
> +    machine.wait_for_unit("funkwhale-beat.service")
> +    machine.wait_for_unit("funkwhale-worker.service")
> +    machine.wait_for_unit("funkwhale.target")
> +
> +    # Website is served.
> +    machine.succeed("curl --fail http://localhost:5000")

This can easily fail:
```shellSession
machine: must succeed: curl --fail http://localhost:5000
machine # curl: (7) Failed to connect to localhost port 5000 after 2 ms: Could not connect to server
machine: output:
!!! Traceback (most recent call last):
!!!   File "<string>", line 9, in <module>
!!!     machine.succeed("curl --fail http://localhost:5000")
!!!
!!! RequestedAssertionFailed: command `curl --fail http://localhost:5000` failed (exit code 7)
An exception has occurred, use %tb to see the full traceback.
```
This is a better way to wait until the interface is up:
```suggestion
    machine.wait_for_console_text("Listening at: http://127.0.0.1:5000")
```
