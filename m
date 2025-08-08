From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.49.0 -> 0.54.0 + split up + relicense
Date: Fri, 08 Aug 2025 15:58:22 +0000
Message-ID: <431976.c3168389484@nixpkgs.nixlore.dev>
In-Reply-To: <431976@nixpkgs.nixlore.dev>
References: <431976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431976#issuecomment-3168389484
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be crashing when running the tests offline after a while with this script (`netbird status` stops succeeding):
```
    import time

    start_all()
    def did_start(node, name, interval=0.5, timeout=20):
      node.wait_for_unit(f"{name}.service")
      node.wait_for_file(f"/var/run/{name}/sock")
      # TODO: NeedsLogin doesn't seem to appear anymore in 0.53.0 when offline
      # `netbird status` returns a full "Disconnected" status during initialization
      # only after a while passes it starts returning "NeedsLogin" help message

      start = time.time()
      ret, output = node.execute(f"{name} status")
      while "Disconnected" in output and (time.time() - start) < timeout:
        time.sleep(interval)
        ret, output = node.execute(f"{name} status")


      assert "NeedsLogin" in output or "Disconnected" in output, f"Neither `NeedsLogin` nor `Disconnected` is present in {output=}"

    did_start(clients, "netbird")
    did_start(clients, "netbird-custom")
    ```
