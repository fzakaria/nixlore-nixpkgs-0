From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix 3D acceleration
Date: Sat, 04 Oct 2025 07:53:04 +0000
Message-ID: <428689.c3368003877@nixpkgs.nixlore.dev>
In-Reply-To: <428689@nixpkgs.nixlore.dev>
References: <428689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428689#issuecomment-3368003877
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current nixpkg master with this patch results in the following error for me (NVIDIA GPU)

```
00:00:01.173147 VMSVGA: Failed to load /nix/store/9s3xab840iqk6xfmx8kisfm0n32pbyby-virtualbox-7.2.0/libexec/virtualbox/VBoxDxVk.so: VERR_INVALID_PARAMETER
00:00:01.173158 VMSVGA3d: 3D support disabled! (vmsvga3dInit -> VERR_INVALID_PARAMETER)
```


Reverting 598d1fd5003537c5f87840b5edbb2335bcb267c5 and using disabled hardinging results in

```
00:00:01.140738 rtldrNativeLoad: dlopen('libGL.so.1', RTLD_NOW | RTLD_LOCAL) failed: libGL.so.1: cannot open shared object file: No such file or directory
00:00:01.140742 VMSVGA3d: failed to load libGL.so.1: VERR_FILE_NOT_FOUND
00:00:01.140745 AssertLogRel /build/VirtualBox-7.2.0/src/VBox/Devices/Graphics/DevVGA-SVGA3d-glLdr.cpp(328) int glLdrInit(PPDMDEVINS): pfnRet
00:00:01.140746 glXGetFBConfigAttrib missing
00:00:01.140749 VMSetError: /build/VirtualBox-7.2.0/src/VBox/Devices/Graphics/DevVGA-SVGA3d-glLdr.cpp(328) int glLdrInit(PPDMDEVINS); rc=VERR_VGA_GL_SYMBOL_NOT_FOUND
00:00:01.140750 VMSetError: Missing OpenGL symbol 'glXGetFBConfigAttrib'
00:00:01.140750
00:00:01.140753 VMSVGA3d: Error loading OpenGL library and resolving necessary functions: VERR_VGA_GL_SYMBOL_NOT_FOUND
00:00:01.140755 VMSVGA3d: 3D support disabled! (vmsvga3dInit -> VERR_VGA_GL_SYMBOL_NOT_FOUND)
```


It does work when reverting 598d1fd5003537c5f87840b5edbb2335bcb267c5 and appying
```
  virtualisation.virtualbox.host.package = pkgs.virtualbox.overrideAttrs (oldAttrs: {
    postPatch =
      oldAttrs.postPatch
      + ''
        substituteInPlace src/VBox/Devices/Graphics/DevVGA-SVGA3d-glLdr.cpp \
        --replace-fail '"libGL.so.1"' '"${pkgs.libGL}/lib/libGL.so.1"'
      '';
  });
```
