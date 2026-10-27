From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: add autoPatchelfIgnoreFiles
Date: Tue, 27 Oct 2026 13:10:57 +0000
Message-ID: <579335.rc4389057085@nixpkgs.nixlore.dev>
In-Reply-To: <579335.patch.ef630deed8ba@nixpkgs.nixlore.dev>
References: <579335@nixpkgs.nixlore.dev> <579335.patch.ef630deed8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579335#discussion_r4389057085
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/autopatchelf.section.md b/doc/hooks/autopatchelf.section.md
> @@ -8,4 +8,15 @@ In certain situations you may want to run the main command (`autoPatchelf`) of t
>  
>  By default `autoPatchelf` will fail as soon as any ELF file requires a dependency which cannot be resolved via the given build inputs. In some situations you might prefer to just leave missing dependencies unpatched and continue to patch the rest. This can be achieved by setting the `autoPatchelfIgnoreMissingDeps` environment variable to a non-empty value. `autoPatchelfIgnoreMissingDeps` can be set to a list like `autoPatchelfIgnoreMissingDeps = [ "libcuda.so.1" "libcudart.so.1" ];` or to `[ "*" ]` to ignore all missing dependencies.
>  
> +In some situations you want to exclude specific ELF files from being patched altogether, for example binaries that must retain their original layout and crash when `patchelf` rewrites them, such as PyInstaller bootloaders. Set the `autoPatchelfIgnoreFiles` environment variable to a list of shell-style glob patterns:

Please one sentence per line.

Also can you formulate this more concrete? `some situations` is hand-wavy.
For example:
```
To skip patching specific ELF files, set `autoPatchelfIgnoreFiles` to a list of shell-style glob patterns:

<your example>

Use this for binaries that crash after `patchelf` rewrites them.
PyInstaller bootloaders are one example.
```
You can also make only one statement before the example. The point is that it should clearly say what it is doing and when to use it. No `some situations` wording because that is unclear.

You can also drop filler words like `altogether`
