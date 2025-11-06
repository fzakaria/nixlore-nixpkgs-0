From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] home-assistant: 2025.10.4 -> 2025.11.0
Date: Thu, 06 Nov 2025 03:04:47 +0000
Message-ID: <457380.rc2496965855@nixpkgs.nixlore.dev>
In-Reply-To: <457380.patch.6d8e1b6d305f@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev> <457380.patch.6d8e1b6d305f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380#discussion_r2496965855
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/sleep_as_android_mqtt/package.nix b/pkgs/servers/home-assistant/custom-components/sleep_as_android_mqtt/package.nix
> @@ -11,20 +11,26 @@
> [...]
> -    hash = "sha256-aJKjHZcRdmiXJdtWRY4fv5oxCHTDIVpvZEwhIE9ISv8=";
> +    hash = "sha256-vJAi63RMF7jdmLUZNmnSqNxbiJi52/PgmTQm0KB3ZP8=";
>    };
>  
> +  postPatch = ''
> +    # Fix incomplete rename of package name
> +    substituteInPlace tests/unit/test_instance.py \
> +      --replace "sleep_as_android." "sleep_as_android_mqtt."

```suggestion
      --replace-fail "sleep_as_android." "sleep_as_android_mqtt."
```
