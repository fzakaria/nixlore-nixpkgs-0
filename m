From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Mon, 06 Apr 2026 22:25:31 +0000
Message-ID: <502320.rc3041996166@nixpkgs.nixlore.dev>
In-Reply-To: <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev> <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#discussion_r3041996166
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tink-tinkey/package.nix b/pkgs/by-name/ti/tink-tinkey/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      rm -rf $bazelOut/external/*remote_jdk*
> +      rm -rf $bazelOut/external/*bazel_tools*
> +      rm -rf $bazelOut/external/*sh_posix_config*
> +      rm -f $bazelOut/external/*.marker
> +      rm -f $bazelOut/external/rules_jvm_external~~maven~maven/*_argsfile
> +    '';
> +
> +    sha256 =

```suggestion
    /*
      Remove all auto-generated local toolchains and their marker
      files to fix fetch phase non-determinism (e.g. from different
      CPU counts in CI)
    */
    preInstall = ''
      rm \
        "$bazelOut"/external/{*local_config_*,*local_jdk*,*remotejdk*,*remote_jdk*,*bazel_tools*,*sh_posix_config*,*.marker,rules_jvm_external~~maven~maven/*_argsfile}
    '';

    hash =
```
