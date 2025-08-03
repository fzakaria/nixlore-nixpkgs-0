From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crush: init at 0.2.1
Date: Sun, 03 Aug 2025 09:26:49 +0000
Message-ID: <430571.rc2249872423@nixpkgs.nixlore.dev>
In-Reply-To: <430571.rc2249825813@nixpkgs.nixlore.dev>
References: <430571@nixpkgs.nixlore.dev> <430571.rc2249825813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430571#discussion_r2249872423
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=github.com/charmbracelet/crush/internal/version.Version=${finalAttrs.version}"
> +  ];
> +
> +  doCheck = false;

The testing/checks causes some failures related to homeless shelter mkdir, not sure how to fix. I'll add a comment but welcome if you have any idea how it can be fixed.

```
       > Running phase: checkPhase
       > ok   github.com/charmbracelet/crush/internal/config  0.168s
       > ok       github.com/charmbracelet/crush/internal/csync   0.254s
       > ok       github.com/charmbracelet/crush/internal/env     0.146s
       > ok       github.com/charmbracelet/crush/internal/fsext   0.151s
       > ok       github.com/charmbracelet/crush/internal/llm/prompt      0.208s
       > panic: Failed to initialize config: failed to load providers: failed to create directory for provider cache: mkdir /homeless-shelter: read-only file system
       >
       > goroutine 1 [running]:
       > github.com/charmbracelet/crush/internal/llm/provider.TestMain(0x1400027a780)
       >  /private/tmp/nix-build-crush-0.2.1.drv-0/source/internal/llm/provider/openai_test.go:22 +0x88
       > main.main()
       >       _testmain.go:47 +0x98
       > FAIL      github.com/charmbracelet/crush/internal/llm/provider    0.589s
       > FAIL
       For full logs, run:
```
