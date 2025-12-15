From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv-unwrapped versionCheckHook fails (darwin)
Date: Mon, 15 Dec 2025 19:44:17 +0000
Message-ID: <471058.c3657311328@nixpkgs.nixlore.dev>
In-Reply-To: <471058@nixpkgs.nixlore.dev>
References: <471058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471058#issuecomment-3657311328
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your input.

This is a weird one. 

I added `set -x` to `preVersionCheck` and got some additional output:

```
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
+++ return 0
+++ echo Executing versionCheckPhase
Executing versionCheckPhase
+++ : ''
+++ local cmdProgram cmdArg echoPrefix
+++ [[ ! -z '' ]]
+++ [[ ! -z mpv ]]
+++ cmdProgram=/nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv
+++ [[ ! -x /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv ]]
+++ [[ -z '' ]]
+++ for cmdArg in "--help" "--version"
++++ _handleCmdOutput /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv --help ''
++++ command=('/nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv' '--help')
++++ local command
++++ local versionOutput
++++ envArgs=()
++++ local envArgs
++++ [[ '' != \* ]]
++++ envArgs+=("--ignore-environment")
+++++ sed -e 's|/nix/store/[^/ ]*/|{{storeDir}}/|g'
++++++ basename /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv
+++++ env --chdir=/ --argv0=mpv --ignore-environment /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv --help
+++++ true
++++ versionOutput=
++++ [[ '' =~ 0\.40\.0 ]]
++++ echoPrefix='Did not'
++++ echo 'Did not'
++++ echo 'Did not' find version 0.40.0 in the output of the command /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv --help
Did not find version 0.40.0 in the output of the command /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv --help
++++ echo ''

+++ echoPrefix='Did not'
+++ [[ Did not == Successfully managed to ]]
+++ for cmdArg in "--help" "--version"
++++ _handleCmdOutput /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv --version ''
++++ command=('/nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv' '--version')
++++ local command
++++ local versionOutput
++++ envArgs=()
++++ local envArgs
++++ [[ '' != \* ]]
++++ envArgs+=("--ignore-environment")
+++++ sed -e 's|/nix/store/[^/ ]*/|{{storeDir}}/|g'
++++++ basename /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv
+++++ env --chdir=/ --argv0=mpv --ignore-environment /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv --version
+++++ true
++++ versionOutput=
++++ [[ '' =~ 0\.40\.0 ]]
++++ echoPrefix='Did not'
++++ echo 'Did not'
++++ echo 'Did not' find version 0.40.0 in the output of the command /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv --version
Did not find version 0.40.0 in the output of the command /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv --version
++++ echo ''

+++ echoPrefix='Did not'
+++ [[ Did not == Successfully managed to ]]
+++ [[ Did not == Did not ]]
+++ exit 2
+ exitHandler
+ exitCode=2
+ set +e
+ '[' -n '' ']'
+ ((  2 != 0  ))
+ runHook failureHook
+ local hookName=failureHook
+ shift
+ local 'hooksSlice=failureHooks[@]'
+ local hook
+ for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
+ _logHook failureHook '_callImplicitHook 0 failureHook'
+ [[ -z 2 ]]
+ local hookKind=failureHook
+ local 'hookExpr=_callImplicitHook 0 failureHook'
+ shift 2
+ declare -F '_callImplicitHook 0 failureHook'
+ type -p '_callImplicitHook 0 failureHook'
+ [[ _callImplicitHook 0 failureHook != _callImplicitHook* ]]
+ _eval '_callImplicitHook 0 failureHook'
+ declare -F '_callImplicitHook 0 failureHook'
+ eval '_callImplicitHook 0 failureHook'
++ _callImplicitHook 0 failureHook
++ local def=0
++ local hookName=failureHook
++ declare -F failureHook
++ type -p failureHook
++ '[' -n '' ']'
++ return 0
+ return 0
+ '[' -n '' ']'
+ return 2
```

But running that exact command seems to work fine...

```
$ env --chdir=/ --argv0=mpv --ignore-environment /nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/bin/mpv --version
mpv v0.40.0 Copyright © 2000-2025 mpv/MPlayer/mplayer2 projects
 built on Jan  1 1980 00:00:00
libplacebo version: v7.351.0
FFmpeg version: 8.0
FFmpeg library versions:
   libavcodec      62.11.100
   libavdevice     62.1.100
   libavfilter     11.4.100
   libavformat     62.3.100
   libavutil       60.8.100
   libswresample   6.1.100
   libswscale      9.1.100
```
