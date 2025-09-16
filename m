From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu25: set as default for zulu
Date: Tue, 16 Sep 2025 18:30:32 +0000
Message-ID: <443523.c3299891727@nixpkgs.nixlore.dev>
In-Reply-To: <443523@nixpkgs.nixlore.dev>
References: <443523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443523#issuecomment-3299891727
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sweethome3d.application` is not building on Darwin:

```
unpacking source archive /nix/store/9k2w3xz2jwzxslpv1hmwh24li91svqq2-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/w90z1kc6rb1fb948cmixfivnkd8kb1nx-build-xml.patch
patching file build.xml
applying patch /nix/store/4jgimkn3f6s49z70v4lblj8a6xz5y52l-config.patch
patching file 'install/macosx/Sweet Home 3D/Contents/app/SweetHome3D.cfg'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Failed to locateorg.apache.tools.ant.Main
ant.home: /nix/store/65sjxxv5836kgsmsk8sib0c93bvyb0vq-ant-1.10.15/share/ant
Classpath: /nix/store/65sjxxv5836kgsmsk8sib0c93bvyb0vq-ant-1.10.15/share/ant/lib/ant-launcher.jar
Launcher JAR: /nix/store/65sjxxv5836kgsmsk8sib0c93bvyb0vq-ant-1.10.15/share/ant/lib/ant-launcher.jar
Launcher Directory: /nix/store/65sjxxv5836kgsmsk8sib0c93bvyb0vq-ant-1.10.15/share/ant/lib
```

The key line seems to be `Failed to locateorg.apache.tools.ant.Main`

PR #364094 might resolve the issue. Or maybe `sweethome3d.application` could be changed to depend on `zulu21`.
