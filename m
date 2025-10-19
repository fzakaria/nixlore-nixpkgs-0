From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.impit: init at 0.7.1
Date: Sun, 19 Oct 2025 17:17:53 +0000
Message-ID: <451542.rc2443404874@nixpkgs.nixlore.dev>
In-Reply-To: <451542.patch.1f3ae303363f@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev> <451542.patch.1f3ae303363f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542#discussion_r2443404874
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  # Disable tests that fail in the sandboxed build environment.
> +  # - basic_client_test.py: Fails with "impit.ConnectError: Failed to connect to the server" due to network restrictions.
> +  # - async_client_test.py & response_test.py: Fail with "Failed: async def functions are not natively supported".
> +  pytestFlagsArray = [
> +    "-k 'not basic_client_test and not async_client_test and not test_setattr'"

Use `disabledTests`.
