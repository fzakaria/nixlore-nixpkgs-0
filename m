From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: start each nspawn container in its own cgroup
Date: Sun, 29 Nov 2026 22:17:16 +0000
Message-ID: <595168.rc4733441174@nixpkgs.nixlore.dev>
In-Reply-To: <595168.rc4733274127@nixpkgs.nixlore.dev>
References: <595168@nixpkgs.nixlore.dev> <595168.rc4733274127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595168#discussion_r4733441174
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -2157,6 +2155,40 @@ def _stream_journal(self) -> None:
> [...]
> +            """
> +        )
> +        return [
> +            sys.executable,
> +            "-I",
> +            "-S",
> +            "-c",
> +            move_and_exec,

i tried putting it in `run-nspawn` instead now, to try and prevent the complications threading might bring
