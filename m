From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] dotnet: april 2026 releases
Date: Fri, 17 Apr 2026 12:52:08 +0000
Message-ID: <504538.rc3100398528@nixpkgs.nixlore.dev>
In-Reply-To: <504538.rc3090727613@nixpkgs.nixlore.dev>
References: <504538@nixpkgs.nixlore.dev> <504538.rc3090727613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504538#discussion_r3100398528
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/dotnet/cross-target/default.nix b/pkgs/test/dotnet/cross-target/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    };
> +
> +in
> +map mkTest [
> +  sdk_10_0
> +  sdk_9_0
> +  sdk_8_0
> +]

I mistakenly thought this was working because I could build `dotnetCorePackages.sdk-8_0.tests.buildDotnetModule.cross-target`, but it does need to be an attrset with recursion enabled to be picked up when building from a parent attribute.
