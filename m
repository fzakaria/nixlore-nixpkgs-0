From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab-execute-time:build from github source, fix build system
Date: Thu, 14 May 2026 22:02:03 +0000
Message-ID: <519888.c4455089644@nixpkgs.nixlore.dev>
In-Reply-To: <519888@nixpkgs.nixlore.dev>
References: <519888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519888#issuecomment-4455089644
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

comparing filenames from https://hydra.nixos.org/build/321138193#tabs-details to this:

```patch
--- /dev/fd/63  2026-05-15 00:00:25.271008727 +0200
+++ /dev/fd/62  2026-05-15 00:00:25.271008727 +0200
@@ -7,26 +7,21 @@
 lib/python3.13/site-packages/jupyterlab_execute_time-3.2.0.dist-info/licenses/LICENSE.txt
 lib/python3.13/site-packages/jupyterlab_execute_time-3.2.0.dist-info/METADATA
 lib/python3.13/site-packages/jupyterlab_execute_time-3.2.0.dist-info/RECORD
-lib/python3.13/site-packages/jupyterlab_execute_time-3.2.0.dist-info/top_level.txt
 lib/python3.13/site-packages/jupyterlab_execute_time-3.2.0.dist-info/WHEEL
 lib/python3.13/site-packages/jupyterlab_execute_time/__init__.py
 lib/python3.13/site-packages/jupyterlab_execute_time/labextension/
-lib/python3.13/site-packages/jupyterlab_execute_time/labextension/build_log.json
 lib/python3.13/site-packages/jupyterlab_execute_time/labextension/package.json
 lib/python3.13/site-packages/jupyterlab_execute_time/labextension/schemas/
 lib/python3.13/site-packages/jupyterlab_execute_time/labextension/schemas/jupyterlab-execute-time/
 lib/python3.13/site-packages/jupyterlab_execute_time/labextension/schemas/jupyterlab-execute-time/package.json.orig
 lib/python3.13/site-packages/jupyterlab_execute_time/labextension/schemas/jupyterlab-execute-time/settings.json
 lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/
-lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/lib_index_js.110050644687415cca75.js
-lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/lib_index_js.110050644687415cca75.js.map
-lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/remoteEntry.c1fc9ff3552b89e3dea6.js
-lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/remoteEntry.c1fc9ff3552b89e3dea6.js.map
-lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/style_index_js.e3248b207ee2564c1324.js
-lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/style_index_js.e3248b207ee2564c1324.js.map
+lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/509.6e4e04e4a33f1f43afd9.js
+lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/559.3e4403e0c35762b7b35e.js
+lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/728.de756ca9b61baac883f6.js
+lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/remoteEntry.2ee89413ce7a2a1617e4.js
 lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/style.js
-lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/vendors-node_modules_date-fns_esm_index_js.bb5155b17a678353747a.js
-lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/vendors-node_modules_date-fns_esm_index_js.bb5155b17a678353747a.js.map
+lib/python3.13/site-packages/jupyterlab_execute_time/labextension/static/third-party-licenses.json
 lib/python3.13/site-packages/jupyterlab_execute_time/__pycache__/
 lib/python3.13/site-packages/jupyterlab_execute_time/__pycache__/__init__.cpython-313.opt-1.pyc
 lib/python3.13/site-packages/jupyterlab_execute_time/__pycache__/__init__.cpython-313.pyc
@@ -39,7 +34,6 @@
 share/jupyter/
 share/jupyter/labextensions/
 share/jupyter/labextensions/jupyterlab-execute-time/
-share/jupyter/labextensions/jupyterlab-execute-time/build_log.json
 share/jupyter/labextensions/jupyterlab-execute-time/install.json
 share/jupyter/labextensions/jupyterlab-execute-time/package.json
 share/jupyter/labextensions/jupyterlab-execute-time/schemas/
@@ -47,12 +41,9 @@
 share/jupyter/labextensions/jupyterlab-execute-time/schemas/jupyterlab-execute-time/package.json.orig
 share/jupyter/labextensions/jupyterlab-execute-time/schemas/jupyterlab-execute-time/settings.json
 share/jupyter/labextensions/jupyterlab-execute-time/static/
-share/jupyter/labextensions/jupyterlab-execute-time/static/lib_index_js.110050644687415cca75.js
-share/jupyter/labextensions/jupyterlab-execute-time/static/lib_index_js.110050644687415cca75.js.map
-share/jupyter/labextensions/jupyterlab-execute-time/static/remoteEntry.c1fc9ff3552b89e3dea6.js
-share/jupyter/labextensions/jupyterlab-execute-time/static/remoteEntry.c1fc9ff3552b89e3dea6.js.map
-share/jupyter/labextensions/jupyterlab-execute-time/static/style_index_js.e3248b207ee2564c1324.js
-share/jupyter/labextensions/jupyterlab-execute-time/static/style_index_js.e3248b207ee2564c1324.js.map
+share/jupyter/labextensions/jupyterlab-execute-time/static/509.6e4e04e4a33f1f43afd9.js
+share/jupyter/labextensions/jupyterlab-execute-time/static/559.3e4403e0c35762b7b35e.js
+share/jupyter/labextensions/jupyterlab-execute-time/static/728.de756ca9b61baac883f6.js
+share/jupyter/labextensions/jupyterlab-execute-time/static/remoteEntry.2ee89413ce7a2a1617e4.js
 share/jupyter/labextensions/jupyterlab-execute-time/static/style.js
-share/jupyter/labextensions/jupyterlab-execute-time/static/vendors-node_modules_date-fns_esm_index_js.bb5155b17a678353747a.js
-share/jupyter/labextensions/jupyterlab-execute-time/static/vendors-node_modules_date-fns_esm_index_js.bb5155b17a678353747a.js.map
+share/jupyter/labextensions/jupyterlab-execute-time/static/third-party-licenses.json
```

i assume this works, is it tested?
