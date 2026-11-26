From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Thu, 26 Nov 2026 20:43:00 +0000
Message-ID: <562711.c7203000483@nixpkgs.nixlore.dev>
In-Reply-To: <562711@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#issuecomment-7203000483
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pushed out the changes with which I got the furthest on macos, but currently it's commented out in `meta.platforms` due to codesigning issues

I'm leaving in the darwin-specific changes in case anyone who actually uses and knows their way around macos wants to finish that

can't steal anything from another package because this would be the first one to build with godot on macos

logs from macos build
```
error: builder for '/nix/store/b9ah2v4zja6awvhkwrgx1sivb0hj0f4z-rhythia-0.2.0.drv' failed with exit code 1;
       last 25 log lines:
       >      at: _parse_material_library (editor/import/3d/resource_importer_obj.cpp:60)
       > WARNING: OBJ: Ambient light for material 'Transparent' is ignored in PBR
       >      at: _parse_material_library (editor/import/3d/resource_importer_obj.cpp:60)
       > [  97% ] reimport | tunnel.obj
       > ERROR: Couldn't open MTL file 'res://meshes/Trig tunnel.mtl', it may not exist or not be readable.
       >    at: _parse_material_library (editor/import/3d/resource_importer_obj.cpp:44)
       > [  98% ] reimport | quad.obj
       > WARNING: OBJ: Ambient light for material 'Material' is ignored in PBR
       >      at: _parse_material_library (editor/import/3d/resource_importer_obj.cpp:60)
       > [  98% ] reimport | panoramic.obj
       > [  99% ] reimport | Finalizing Asset Import...
       > [ DONE ] reimport
       >
       > [   0% ] reimport | Started (Re)Importing Assets (160 steps)
       > [   0% ] reimport | Executing post-reimport operations...
       > [ DONE ] reimport
       >
       > ERROR: Cannot export project with preset "macOS" due to configuration errors:
       > Invalid bundle identifier: Identifier is missing.
       > Warning: Notarization is disabled. The exported project will be blocked by Gatekeeper if it's downloaded from an unknown source.
       > Code signing: Using ad-hoc signature. The exported project will be blocked by Gatekeeper
       >
       >    at: _fs_changed (editor/editor_node.cpp:1401)
       > ERROR: Project export for preset "macOS" failed.
       >    at: _fs_changed (editor/editor_node.cpp:1417)
       For full logs, run:
           nix log /nix/store/b9ah2v4zja6awvhkwrgx1sivb0hj0f4z-rhythia-0.2.0.drv
```
