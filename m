From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Sun, 30 Nov 2025 15:37:02 +0000
Message-ID: <459416.c3592705843@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#issuecomment-3592705843
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a dev output (just not the "dev" output)

On November 30, 2025 2:55:36 PM UTC, Sandro ***@***.***> wrote:
>@SuperSandro2000 commented on this pull request.
>
>
>
>> @@ -332,6 +341,16 @@ extendMkDerivation {
> 
>       inherit doInstallCheck;
>       inherit allowFHSReferences;
>+      inherit includeRemoveStubsFromRunpathHook;
>+
>+      postFixup =
>+        postFixup
>+        + optionalString finalAttrs.includeRemoveStubsFromRunpathHook ''
>+          nixLog "installing stub removal runpath hook"
>+          mkdir -p "''${!outputStubs:?}/nix-support"
>+          printWords >>"''${!outputStubs:?}/nix-support/propagated-build-inputs" \
>
>Do we really need to propagate this to runtime? Why no dev output?
>
