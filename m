From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 09:24:03 +0000
Message-ID: <471934.rc2630249775@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2630249775
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/peerbanhelper.nix b/nixos/tests/peerbanhelper.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("peerbanhelper.service")
> +    machine.wait_for_open_port(9898)
> +    response = machine.succeed("curl -f http://localhost:9898")
> +    if "PeerBanHelper" not in response:
> +      raise Exception("WebUI did not return expected content")

The test checks if "PeerBanHelper" is in the response, but this is a somewhat fragile test. If the application changes its branding or the webUI content changes, the test would fail. Consider checking for HTTP status 200 or looking for more stable markers like HTML structure tags.
```suggestion
    if "<html" not in response:
      raise Exception("WebUI did not return expected HTML content")
```
