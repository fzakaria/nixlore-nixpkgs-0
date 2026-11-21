From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.13.0 -> 3.0.1
Date: Sat, 21 Nov 2026 20:14:27 +0000
Message-ID: <590890.rc4654769342@nixpkgs.nixlore.dev>
In-Reply-To: <590890.patch.5cdc9d851641@nixpkgs.nixlore.dev>
References: <590890@nixpkgs.nixlore.dev> <590890.patch.5cdc9d851641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590890#discussion_r4654769342
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/aurral.nix b/nixos/tests/aurral.nix
> @@ -25,5 +25,13 @@
>      machine.wait_for_open_port(3001)
>  
>      machine.succeed('curl --fail http://localhost:3001/api/health')
> +
> +    with subtest("Reaps orphaned download and plugin processes"):

The name of the test case claims something it doesn't test - that it reaps plugin processes. At no point we start any plugins here...

Honestly, this is another case where you are adding a check that doesn't test aurral behavior but instead the infrastructure around it (in previous cases it was systemd; now it's init). Why do we need this check here at all?
