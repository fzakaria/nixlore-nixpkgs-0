From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Thu, 12 Sep 2024 16:42:18 +0000
Message-ID: <341215.rc1757229517@nixpkgs.nixlore.dev>
In-Reply-To: <341215.rc1755178959@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.rc1755178959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1757229517
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qubes-core-qrexec/default.nix b/pkgs/development/python-modules/qubes-core-qrexec/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +    # Maybe all of those packages should be built as one, but it is complicated.
> +    # As a temporary solution, I think persistent name should be good enough?..
> +    patchPhase = ''
> +      substituteInPlace qrexec.h \
> +        --replace-fail "/var/run/qubes/qrexec-agent-fdpass" "${agent}/bin/qrexec-agent-fdpass" \
> +        --replace-fail "/var/run/qubes/qrexec-agent" "${agent}/bin/qrexec-agent" \
> +        --replace-fail "/usr/lib/qubes/qubes-rpc-multiplexer" "${agent}/bin/qubes-rpc-multiplexer" \
> +        --replace-fail "/usr/bin/qrexec-policy-exec" "/run/current-system/sw/bin/qrexec-policy-exec"

I don't think there is a good solution here, those packages are coupled too tightly.

We have too many runtime dependencies to resolve here, I think it all needs to be built as a part of one big derivation/depend on system environment instead.

~~Actually, second solution seems fine,~~ /run/current-system is a dirty hack, yet we can just depend on PATH, and provide everything to systemd services/wrap users of those commands with custom PATH?.. However, I don't think it is possible everywhere, and still too fragile.

I'll package everything as a single package.

```mermaid
graph LR
  daemon --> util
  agent --> util
  python --> util
  
  util -- qrexec-policy-exec --> python
  util -- qrexec-agent-fdpass, qrexec-agent, qubes-rpc-multiplexer --> agent
  python -- qrexec-client-vm, qubes-rpc-multiplexer --> agent
  python -- qrexec-client --> daemon
```
