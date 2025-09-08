From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: add hiprt support
Date: Mon, 08 Sep 2025 12:34:19 +0000
Message-ID: <441142.c3266088283@nixpkgs.nixlore.dev>
In-Reply-To: <441142@nixpkgs.nixlore.dev>
References: <441142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441142#issuecomment-3266088283
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the blender.crash.txt file. There isn't much. but maybe the traceback can be helpful.
```
# Blender 4.5.2, Unknown revision
bpy.ops.wm.splash()  # Operator
bpy.ops.wm.tool_set_by_id(name="builtin.select_box", cycle=False, space_type='VIEW_3D')  # Operator
bpy.ops.screen.userpref_show()  # Operator
bpy.context.space_data.context = 'RENDER'  # Property
bpy.context.scene.render.engine = 'CYCLES'  # Property
bpy.context.scene.cycles.device = 'GPU'  # Property

# backtrace
/nix/store/v47sg9hj3wc5g08dsx6pzkrgwqjj67j9-blender-4.5.2/bin/blender() [0x10cd566]
/nix/store/v47sg9hj3wc5g08dsx6pzkrgwqjj67j9-blender-4.5.2/bin/blender() [0x76c665]
/nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7f1c0a2419c0]

# Python backtrace
```

Here's the crash log from --debug-all:
[blender-crash.log](https://github.com/user-attachments/files/22210593/blender-crash.log)
