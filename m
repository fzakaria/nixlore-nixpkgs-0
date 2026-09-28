From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sockseek: init at 3.0.5
Date: Mon, 28 Sep 2026 19:44:21 +0000
Message-ID: <567985.rc4126343413@nixpkgs.nixlore.dev>
In-Reply-To: <567985.rc4126233030@nixpkgs.nixlore.dev>
References: <567985@nixpkgs.nixlore.dev> <567985.rc4126233030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567985#discussion_r4126343413
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sockseek/package.nix b/pkgs/by-name/so/sockseek/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  dotnetBuildFlags = [
> +    "--property:PublishSingleFile=true"
> +    "--property:PublishTrimmed=true"
> +    "--property:OpenApiGenerateDocuments=false"
> +  ];
> +  executables = [ "sockseek" ];
> +
> +  # FIXME: Dotnet is turbobroken with IPv6 on networks without such connectivity

Oops, this is a local override thingie which we did to get this to build. It's not really necessary on networks where IPv6 connectivity exists, but we had to include it for our local build of the package because our ISP doesn't provide IPv6, but we don't disable it in the kernel (and Nuget does a pretty weird thing of using IPv6 anyway, in such scenarios: https://github.com/NuGet/Home/issues/13838 ).

Will remove with the next force-push, it shouldn't be needed for Nixpkgs we think, as long as Hydra instances either have IPv6 uplink or disable IPv6 completely.
