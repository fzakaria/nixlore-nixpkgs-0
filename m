From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: fix cross compilation
Date: Wed, 04 Nov 2026 09:07:11 +0000
Message-ID: <577514.rc4465686396@nixpkgs.nixlore.dev>
In-Reply-To: <577514.rc4465387906@nixpkgs.nixlore.dev>
References: <577514@nixpkgs.nixlore.dev> <577514.rc4465387906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577514#discussion_r4465686396
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
> @@ -46,6 +46,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postPatch =
> +    # tests/modules/Makefile hardcodes CC=gcc and LD=gcc on Linux, which breaks cross-compilation
> +    # Use ?= so the environment CC is respected
> +    # see https://github.com/redis/redis/issues/15395
> +    ''
> +      substituteInPlace tests/modules/Makefile \
> +        --replace-fail 'CC = gcc' 'CC ?= gcc' \
> +        --replace-fail 'LD = gcc' 'LD ?= gcc'

I'm not sure i understand your point
The redis Makefile hardcodes CC and LD, the goal of this pr is to use ?= so that the environment CC and LD are picked up instead.

Removing the LD patch fails the compilation

```
       > /nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash: line 1: gcc: command not found
       > make[2]: *** [Makefile:109: commandfilter.so] Error 127
       > make[2]: *** Waiting for unfinished jobs....
       > rm auth.xo hooks.xo publish.xo moduleauthtwo.xo aclcheck.xo postnotifications_perkey_metadata.xo internalsecret.xo list.xo hash.xo timer.xo keymeta_notify.xo propagate.xo usercall.xo datatype2.xo getchannels.xo mallocsize.xo crash.xo scan.xo eventloop.xo basics.xo fork.xo cmdintrospection.xo atomicslotmigration.xo misc.xo testrdb.xo blockedclient.xo cluster_topology.xo moduleconfigs.xo rdbloadsave.xo postnotifications.xo defragtest.xo moduleconfigstwo.xo infotest.xo stream.xo keyspace_events.xo test_lazyfree.xo blockonkeys.xo keyspecs.xo commandfilter.xo getkeys.xo test_keymeta.xo zset.xo configaccess.xo reply.xo datatype.xo blockonbackground.xo subcommands.xo
       > make[2]: Leaving directory '/build/source/tests/modules'
       > make[1]: *** [Makefile:428: module_tests] Error 2
       > make[1]: Leaving directory '/build/source/src'
```
