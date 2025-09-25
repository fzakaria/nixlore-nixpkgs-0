From: "techyporcupine" <techyporcupine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: fails to build projects based on `esp-idf` framework due to platformio
Date: Thu, 25 Sep 2025 01:35:09 +0000
Message-ID: <442676.c3331368798@nixpkgs.nixlore.dev>
In-Reply-To: <442676@nixpkgs.nixlore.dev>
References: <442676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442676#issuecomment-3331368798
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping this; having the issue as well.
```
TypeError: stat: path should be string, bytes, os.PathLike or integer, not NoneType:
  File "/nix/store/0jf6x26nwzgx9d616qiw163d3jgm404k-platformio-6.1.18/lib/python3.13/site-packages/platformio/builder/main.py", line 175:
    env.SConscript("$BUILD_SCRIPT")
  File "/home/techyporcupine/.platformio/packages/tool-scons/scons-local-4.8.1/SCons/Script/SConscript.py", line 620:
    return _SConscript(self.fs, *files, **subst_kw)
  File "/home/techyporcupine/.platformio/packages/tool-scons/scons-local-4.8.1/SCons/Script/SConscript.py", line 280:
    exec(compile(scriptdata, scriptname, 'exec'), call_stack[-1].globals)
  File "/home/techyporcupine/.platformio/platforms/espressif32/builder/main.py", line 526:
    target_elf = env.BuildProgram()
  File "/home/techyporcupine/.platformio/packages/tool-scons/scons-local-4.8.1/SCons/Util/envs.py", line 252:
    return self.method(*nargs, **kwargs)
  File "/nix/store/0jf6x26nwzgx9d616qiw163d3jgm404k-platformio-6.1.18/lib/python3.13/site-packages/platformio/builder/tools/piobuild.py", line 62:
    env.ProcessProgramDeps()
  File "/home/techyporcupine/.platformio/packages/tool-scons/scons-local-4.8.1/SCons/Util/envs.py", line 252:
    return self.method(*nargs, **kwargs)
  File "/nix/store/0jf6x26nwzgx9d616qiw163d3jgm404k-platformio-6.1.18/lib/python3.13/site-packages/platformio/builder/tools/piobuild.py", line 142:
    env.BuildFrameworks(env.get("PIOFRAMEWORK"))
  File "/home/techyporcupine/.platformio/packages/tool-scons/scons-local-4.8.1/SCons/Util/envs.py", line 252:
    return self.method(*nargs, **kwargs)
  File "/nix/store/0jf6x26nwzgx9d616qiw163d3jgm404k-platformio-6.1.18/lib/python3.13/site-packages/platformio/builder/tools/piobuild.py", line 352:
    SConscript(env.GetFrameworkScript(name), exports="env")
  File "/home/techyporcupine/.platformio/packages/tool-scons/scons-local-4.8.1/SCons/Script/SConscript.py", line 684:
    return method(*args, **kw)
  File "/home/techyporcupine/.platformio/packages/tool-scons/scons-local-4.8.1/SCons/Script/SConscript.py", line 620:
    return _SConscript(self.fs, *files, **subst_kw)
  File "/home/techyporcupine/.platformio/packages/tool-scons/scons-local-4.8.1/SCons/Script/SConscript.py", line 280:
    exec(compile(scriptdata, scriptname, 'exec'), call_stack[-1].globals)
  File "/home/techyporcupine/.platformio/platforms/espressif32/builder/frameworks/espidf.py", line 151:
    assert os.path.isdir(TOOLCHAIN_DIR)
  File "<frozen genericpath>", line 51:
```
