From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brlcad: missing libz in some executables
Date: Tue, 17 Nov 2026 06:31:03 +0000
Message-ID: <589351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589351
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage @wishstudio 58 executables out of the 262 provided are missing `libz`


```sh
nix-build -A brlcad
find ./result/bin -type f -print0 |
  xargs -0 -P "$(nproc)" -n 1 sh -c '
    missing=$(ldd "$0" 2>/dev/null | grep "not found")
    if [ -n "$missing" ]; then
      printf "%-25s%s\n" "$0" "$missing"
    fi
  '
```

```
./result/bin/patch-g     	libz.so.1 => not found
./result/bin/g-step      	libz.so.1 => not found
./result/bin/asc-nmg     	libz.so.1 => not found
./result/bin/picket_fence	libz.so.1 => not found
./result/bin/g-stl       	libz.so.1 => not found
./result/bin/dxf-g       	libz.so.1 => not found
./result/bin/g-ply       	libz.so.1 => not found
./result/bin/g-jack      	libz.so.1 => not found
./result/bin/fast4-g     	libz.so.1 => not found
./result/bin/g-nff       	libz.so.1 => not found
./result/bin/glint       	libz.so.1 => not found
./result/bin/window      	libz.so.1 => not found
./result/bin/rpatch      	libz.so.1 => not found
./result/bin/g-obj       	libz.so.1 => not found
./result/bin/tankill-g   	libz.so.1 => not found
./result/bin/bolt        	libz.so.1 => not found
./result/bin/gex         	libz.so.1 => not found
./result/bin/g-shell-rect	libz.so.1 => not found
./result/bin/propeller   	libz.so.1 => not found
./result/bin/vdeck       	libz.so.1 => not found
./result/bin/nastran-g   	libz.so.1 => not found
./result/bin/g-var       	libz.so.1 => not found
./result/bin/tgf-g       	libz.so.1 => not found
./result/bin/g-x3d       	libz.so.1 => not found
./result/bin/window_frame	libz.so.1 => not found
./result/bin/dbupgrade   	libz.so.1 => not found
./result/bin/g-vrml      	libz.so.1 => not found
./result/bin/g-off       	libz.so.1 => not found
./result/bin/fence       	libz.so.1 => not found
./result/bin/naca456     	libz.so.1 => not found
./result/bin/wire        	libz.so.1 => not found
./result/bin/obj-g       	libz.so.1 => not found
./result/bin/g-dxf       	libz.so.1 => not found
./result/bin/stl-g       	libz.so.1 => not found
./result/bin/g-iges      	libz.so.1 => not found
./result/bin/tree        	libz.so.1 => not found
./result/bin/off-g       	libz.so.1 => not found
./result/bin/g-raw       	libz.so.1 => not found
./result/bin/gastank     	libz.so.1 => not found
./result/bin/3dm-g       	libz.so.1 => not found
./result/bin/shp-g       	libz.so.1 => not found
./result/bin/jack-g      	libz.so.1 => not found
./result/bin/k-g         	libz.so.1 => not found
./result/bin/comgeom-g   	libz.so.1 => not found
./result/bin/gdiff       	libz.so.1 => not found
./result/bin/iges-g      	libz.so.1 => not found
./result/bin/step-g      	libz.so.1 => not found
./result/bin/gcv         	libz.so.1 => not found
./result/bin/cv          	libz.so.1 => not found
./result/bin/nirt        	libz.so.1 => not found
./result/bin/g-acad      	libz.so.1 => not found
./result/bin/g-voxel     	libz.so.1 => not found
./result/bin/handle      	libz.so.1 => not found
./result/bin/g-egg       	libz.so.1 => not found
./result/bin/enf-g       	libz.so.1 => not found
./result/bin/raw-g       	libz.so.1 => not found
./result/bin/gltf-g      	libz.so.1 => not found
./result/bin/ply-g       	libz.so.1 => not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/589351
