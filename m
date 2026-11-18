From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: 1.72.1 -> 1.75.0
Date: Wed, 18 Nov 2026 20:07:56 +0000
Message-ID: <589277.rc4620080016@nixpkgs.nixlore.dev>
In-Reply-To: <589277.patch.73ad5f6ecc19@nixpkgs.nixlore.dev>
References: <589277@nixpkgs.nixlore.dev> <589277.patch.73ad5f6ecc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589277#discussion_r4620080016
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
> @@ -13,27 +13,27 @@
> [...]
>    nativeBuildInputs = [
> -    gradle
> +    gradle_9
>      makeWrapper
>    ];
>  
>    # Required on Darwin to avoid SocketException during Gradle operations
>    __darwinAllowLocalNetworking = true;

The failure is due to the darwin sandbox, `runelite`, `ghidra`, `signal-cli` and `pkl` use this same setting to fix it:
```suggestion
  # Required on Darwin to avoid SocketException during Gradle operations
  __darwinAllowLocalNetworking = true;

  # Java's dual-stack sockets prevent Gradle from connecting to its daemon
  # inside the Darwin sandbox.
  env = lib.optionalAttrs stdenvNoCC.hostPlatform.isDarwin {
    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
  };
```
