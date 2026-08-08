From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 13:38:46 +0000
Message-ID: <545814.rc3740771042@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3740246081@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3740246081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3740771042
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freenet-core.nix b/nixos/tests/freenet-core.nix
> @@ -0,0 +1,25 @@
> [...]
> +  testScript = ''
> +    machine.wait_for_unit("freenet-core.service")
> +    machine.wait_for_open_port(7509)
> +    machine.succeed("curl --fail http://127.0.0.1:7509/")
> +    machine.succeed("test $(systemctl show freenet-core.service -P DynamicUser) = yes")
> +    machine.succeed("test -d /var/lib/freenet-core")
> +    machine.succeed("test -d /var/log/freenet-core")
> +  '';

I tested this rather than assuming the upstream suite could be packaged as VM artifacts. Enabling `doCheck` with `cargoTestFlags = [ "--lib" ];` ran 4,297 library tests: 4,186 passed, 86 failed, and 25 were ignored. Most failures come from fixture crates whose locked `freenet-stdlib` 0.3.5 dependency is absent from the vendored source, with additional sandbox/platform/read-only assumptions. Building the test binaries without running them would add substantial build output but would not make those fixtures executable in the VM. I am therefore keeping the VM focused on the installed `freenet` daemon, which exercises startup, the web endpoint, managed directories, hardening properties, and journal output.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
