From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-cli: remove unnecessary xcbuild
Date: Mon, 30 Mar 2026 00:46:16 +0000
Message-ID: <502979.c4151487456@nixpkgs.nixlore.dev>
In-Reply-To: <502979@nixpkgs.nixlore.dev>
References: <502979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502979#issuecomment-4151487456
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't really test on master using the GitHub Actions runner that the nixpkgs-review came from, because it just uses the cached version.

But on the community builder, it fails to build with sandbox=false when this PR's HEAD is rebased atop master. On master, it builds.

Looking at the logs on the community builder, it does seem to require xcodebuild:
```joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR Traceback (most recent call last):
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/gyp_main.py", line 45, in <module>
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     sys.exit(gyp.script_main())
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR              ~~~~~~~~~~~~~~~^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 700, in script_main
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     return main(sys.argv[1:])
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 692, in main
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     return gyp_main(args)
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 677, in gyp_main
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     generator.GenerateOutput(flat_list, targets, data, params)
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py", line 2682, in GenerateOutput
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     writer.Write(
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     ~~~~~~~~~~~~^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR         qualified_target,
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR         ^^^^^^^^^^^^^^^^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     ...<4 lines>...
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR         part_of_all=qualified_target in needed_targets,
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     )
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     ^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py", line 925, in Write
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     self.WriteSources(
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     ~~~~~~~~~~~~~~~~~^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR         configs,
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR         ^^^^^^^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     ...<9 lines>...
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR         ),
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR         ^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     )
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     ^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py", line 1408, in WriteSources
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     cflags = self.xcode_settings.GetCflags(
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR         configname, arch=config.get("xcode_configuration_platform")
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     )
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 661, in GetCflags
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     archs = self.GetActiveArchs(self.configname)
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 510, in GetActiveArchs
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     xcode_archs_default = GetXcodeArchsDefault()
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 120, in GetXcodeArchsDefault
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     xcode_version, _ = XcodeVersion()
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR                        ~~~~~~~~~~~~^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 1502, in XcodeVersion
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     version_list = GetStdoutQuiet(["xcodebuild", "-version"]).splitlines()
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR                    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 1560, in GetStdoutQuiet
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     job = subprocess.Popen(cmdlist, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/store/mhjyyfwz4nkbbznzd2plyk16m6bs79ck-python3-3.13.12-env/lib/python3.13/subprocess.py", line 1039, in __init__
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     self._execute_child(args, executable, preexec_fn, close_fds,
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR                         pass_fds, cwd, env,
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR                         ^^^^^^^^^^^^^^^^^^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     ...<5 lines>...
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR                         gid, gids, uid, umask,
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR                         ^^^^^^^^^^^^^^^^^^^^^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR                         start_new_session, process_group)
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR   File "/nix/store/mhjyyfwz4nkbbznzd2plyk16m6bs79ck-python3-3.13.12-env/lib/python3.13/subprocess.py", line 1991, in _execute_child
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR     raise child_exception_type(errno_num, err_msg, err_filename)
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR FileNotFoundError: [Errno 2] No such file or directory: 'xcodebuild'
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! configure error
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! stack Error: `gyp` failed with exit code: 1
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! stack at ChildProcess.<anonymous> (/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/node-gyp/lib/configure.js:317:18)
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! stack at ChildProcess.emit (node:events:508:28)
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:294:12)
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! System Darwin 24.6.0
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! command "/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node" "/nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/.bin/node-gyp" "rebuild"
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! cwd /nix/var/nix/builds/nix-45242-3977093281/source/packages/app-cli/node_modules/keytar
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! node -v v24.14.0
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! node-gyp -v v11.2.0
joplin-cli-x86_64-darwin> ➤ YN0000: │ keytar@npm:7.9.0 STDERR gyp ERR! not ok
joplin-cli-x86_64-darwin> ➤ YN0009: │ keytar@npm:7.9.0 couldn't be built successfully (exit code 1, logs can be found here: /nix/var/nix/builds/nix-45242-3977093281/xfs-79482009/build.log)
```
