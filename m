From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victoriatraces: init at 0.2.0
Date: Mon, 22 Sep 2025 11:52:24 +0000
Message-ID: <441750.rc2367922043@nixpkgs.nixlore.dev>
In-Reply-To: <441750.rc2357877383@nixpkgs.nixlore.dev>
References: <441750@nixpkgs.nixlore.dev> <441750.rc2357877383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441750#discussion_r2367922043
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/victoriatraces/service-endpoints.nix b/nixos/tests/victoriatraces/service-endpoints.nix
> @@ -0,0 +1,34 @@
> [...]
> +    machine.succeed("curl --fail http://localhost:10428/select/vmui")
> +    machine.succeed("curl --fail http://localhost:10428/metrics | grep -E '^(vm_|process_)'")
> +    machine.succeed("curl --fail http://localhost:10428/select/jaeger/api/services")
> +
> +    machine.succeed("curl --fail -X POST http://localhost:10428/insert/opentelemetry/v1/traces -H 'Content-Type: application/x-protobuf'")
> +
> +    machine.succeed("test -d /var/lib/victoriatraces")
> +  '';

Good suggestion. I've implemented a couple of these as subtests 👍
