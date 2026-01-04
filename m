From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: fix filebrowser crash on Gnome 49
Date: Sun, 04 Jan 2026 17:47:12 +0000
Message-ID: <470594.c3708285893@nixpkgs.nixlore.dev>
In-Reply-To: <470594@nixpkgs.nixlore.dev>
References: <470594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470594#issuecomment-3708285893
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compiled this with nixpkgs-review but the wrapper does not mention GSETTINGS_SCHEMA_PATH:

```
strings results/freecad-x86_64-linux/bin/freecad
[...]
/nix/store/7jb8d74ldbk5q5p97wsa1l1wj91sj7mq-freecad-1.0.2/bin/.FreeCAD-wrapped
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:
makeCWrapper '/nix/store/7jb8d74ldbk5q5p97wsa1l1wj91sj7mq-freecad-1.0.2/bin/.FreeCAD-wrapped' \
    --inherit-argv0 \
    --set 'COIN_GL_NO_CURRENT_CONTEXT_CHECK' '1' \
    --prefix 'PATH' ':' '/nix/store/m6mh0rs95jxm1ym2161r3f4m3x7rhmxf-libredwg-0.13.3/bin:/nix/store/qx57h2zca1vilqmacx6a7gj7iwbxwpa3-which-2.23/bin' \
    --prefix 'PYTHONPATH' ':' '/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/site-packages:/nix/store/zkd5fmq52j0aiqwg3sj8aiqbg0ks8l0r-boost-1.87.0/lib/python3.13/site-packages:/nix/store/8qz5vyqm69h2qp7rzn6rfn7zx7jv8fkn-python3.13-gitpython-3.1.45/lib/python3.13/site-packages:/nix/store/y44a37qb91ci43pfz4zkx316sb83z4gj-python3.13-ifcopenshell-0.8.0\
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/ird0gml23rkk7wybqyh4xdi3b8clwv28-qtbase-6.10.1-only-plugins-qml/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/qw81vyvzl61il9y6p57sdw9q60s2ixzh-qtsvg-6.10.1/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/9qpnp7q1jjwmxdj9ncb4kshpcbsi3j54-qtdeclarative-6.10.1/lib/qt-6/plugins' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/9qpnp7q1jjwmxdj9ncb4kshpcbsi3j54-qtdeclarative-6.10.1/lib/qt-6/qml' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/1hfck28lfq5whh918smx90ma6sinl7hn-qttools-6.10.1/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/bpfyz8k1q5kla3vfqzcn7bbrsbn43wxi-qtwayland-6.10.1/lib/qt-6/plugins' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/bpfyz8k1q5kla3vfqzcn7bbrsbn43wxi-qtwayland-6.10.1/lib/qt-6/qml' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/lw6dpb0jxrycsc9lzl1c9spmd7ikw9r7-qtwebsockets-6.10.1/lib/qt-6/qml' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/mlvpa7zwbp0rkkmaax1k67cfyxr1a9a7-qtwebchannel-6.10.1/lib/qt-6/qml' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/g5ki993dx9jrkax2h0mgna8kyj9jjcmf-qtpositioning-6.10.1/lib/qt-6/plugins' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/g5ki993dx9jrkax2h0mgna8kyj9jjcmf-qtpositioning-6.10.1/lib/qt-6/qml' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/nvax3jdqhgw2isl2h8xldiv9f2l20ynl-qtwebengine-6.10.1/lib/qt-6/plugins' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/nvax3jdqhgw2isl2h8xldiv9f2l20ynl-qtwebengine-6.10.1/lib/qt-6/qml' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/7jb8d74ldbk5q5p97wsa1l1wj91sj7mq-freecad-1.0.2/share'
# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```
