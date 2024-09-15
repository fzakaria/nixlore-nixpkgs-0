From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Sun, 15 Sep 2024 16:29:17 +0000
Message-ID: <341215.rc1760119557@nixpkgs.nixlore.dev>
In-Reply-To: <341215.rc1755178959@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.rc1755178959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1760119557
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

Cycles are resolved
