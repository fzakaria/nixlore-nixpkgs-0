From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Fri, 06 Nov 2026 23:58:33 +0000
Message-ID: <583840.rc4498891734@nixpkgs.nixlore.dev>
In-Reply-To: <583840.patch.7f7fa763267c@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev> <583840.patch.7f7fa763267c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r4498891734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -44,7 +46,24 @@ let
> [...]
> +        disabledTestPaths = oldAttrs.disabledTestPaths ++ [
> +          "tests/botocore_tests/unit/test_endpoint_provider.py"
> +          "tests/botocore_tests/unit/test_utils.py"
> +        ];
> +      });
> +
> +      anthropic = super.anthropic.overridePythonAttrs (oldAttrs: {
> +        version = "1.12.0";

Why do we pin this to an older version than what's specified in https://github.com/home-assistant/core/blob/2026.11.0/requirements_all.txt#L583?
