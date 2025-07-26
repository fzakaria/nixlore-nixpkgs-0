From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: update composer parameters and variable expansion
Date: Sat, 26 Jul 2025 14:19:31 +0000
Message-ID: <428443.rc2232999586@nixpkgs.nixlore.dev>
In-Reply-To: <428443.patch.55efdc126f2a@nixpkgs.nixlore.dev>
References: <428443@nixpkgs.nixlore.dev> <428443.patch.55efdc126f2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428443#discussion_r2232999586
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
> @@ -35,9 +32,9 @@ composerVendorConfigureHook() {
>        --no-interaction \
>        --no-progress \
>        --optimize-autoloader \
> -      "${composerNoDev}" \
> -      "${composerNoPlugins}" \
> -      "${composerNoScripts}" \
> +      ${composerNoDev:+$composerNoDev} \

Using the same code from the discourse conversation, I am seeing this error:

```
      last 19 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/g3bzv26m24llkrk0parnlcxx0i721x5k-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Executing composerVendorConfigureHook
       > Setting COMPOSER_ROOT_VERSION to 11.0.0
       > Using `composer.lock` file from the source package
       > Finished composerVendorConfigureHook
       > Running phase: buildPhase
       > Executing composerVendorBuildHook
       > Setting some required environment variables for Composer...
       >
       >                                
       >   Command "1" is not defined.  
       >                                
       >
       For full logs, run:

```

I think the culprit is this line and the `composerNoScripts` line below.

When you run this debug statement just before the `composer install` command
``` bash
echo ${composerNoDev:+$composerNoDev}
echo ${composerNoPlugins:+$composerNoPlugins}
echo ${composerNoPlugins:+$composerNoScripts}
```
you get

```
1

1
```
 
Your mileage may vary, depending on the settings of your package.
