From: "juk0de" <juk0de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: paperwork-2.2.5
Date: Wed, 22 Jul 2026 16:41:14 +0000
Message-ID: <544605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544605
X-GitHub-Login: juk0de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Updated nixpkgs to:
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1784497964,
        "narHash": "sha256-vlHUuqAcbcH2RKmHbPiuQzbv1pnzzavXnI62RD0bqCU=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "241313f4e8e508cb9b13278c2b0fa25b9ca27163",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
and ran `nixos-rebuilt boot`.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/fm5hjn8l8j801978ii36qgjrddjk502w-paperwork-2.2.5.drv'.                                                                                                                                                                                                                                   
       Reason: builder failed with exit code 1.                                                                                                                                                                                                                                                                          
       Output paths:                                                                                                                                                                                                                                                                                                     
         /nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5                                                                                                                                                                                                                                                     
         /nix/store/vc1kdp4s02dvc8gk8n4v4k1f9l4hnk7q-paperwork-2.2.5-dist                                                                                                                                                                                                                                                
       Last 25 log lines:                                                                                                                                                                                                                                                                                                
       > [ERROR ] [openpaperwork_gtk.widgets.progress] Failed to load widget tree                                                                                                                                                                                                                                        
       > [WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None                                                                                                                                                                                                      
       > [WARNING] [openpaperwork_gtk.uncaught_exception] Failed to load widget tree                                                                                                                                                                                                                                     
       > [ERROR ] [openpaperwork_core.logs.print ] === UNCAUGHT EXCEPTION ===                                                                                                                                                                                                                                            
       > Traceback (most recent call last):                                                                                                                                                                                                                                                                              
       >   File "/nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/bin/paperwork-gtk", line 8, in <module>                                                                                                                                                                                                     
       >     sys.exit(main())                                                                                                                                                                                                                                                                                            
       >              ~~~~^^                                                                                                                                                                                                                                                                                             
       >   File "/nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/lib/python3.14/site-packages/paperwork_gtk/main.py", line 236, in main                                                                                                                                                                      
       >     main_main(sys.argv[1:])                                                                                                                                                                                                                                                                                     
       >     ~~~~~~~~~^^^^^^^^^^^^^^                                                                                                                                                                                                                                                                                     
       >   File "/nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/lib/python3.14/site-packages/paperwork_gtk/main.py", line 230, in main_main                                                                                                                                                                 
       >     core.call_all("cmd_run", console, args)                                                                                                                                                                                                                                                                     
       >     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/nhpmkxbhwah2p3xz38k4czja5hlj49hr-python3.14-openpaperwork-core-2.2.5/lib/python3.14/site-packages/openpaperwork_core/__init__.py", line 406, in call_all
       >     callback(*args, **kwargs)
       >     ~~~~~~~~^^^^^^^^^^^^^^^^^
       >   File "/nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/lib/python3.14/site-packages/paperwork_gtk/cmd/install.py", line 155, in cmd_run
       >     self._install(console, icon_base_dir, data_base_dir)
       >     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/lib/python3.14/site-packages/paperwork_gtk/cmd/install.py", line 44, in _install
       >     assert PKG_RESOURCES_AVAILABLE
       >            ^^^^^^^^^^^^^^^^^^^^^^^
       > AssertionError
       > [ERROR ] [openpaperwork_core.logs.print ] ==========================
       For full logs, run:
         nix log /nix/store/fm5hjn8l8j801978ii36qgjrddjk502w-paperwork-2.2.5.drv
error: Cannot build '/nix/store/c7kisvamcq5kqj2vjbcwlifzzzanjwhs-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/llmdqljd1h4zv3dfdsalwbkwn7zgap71-system-path
error: Cannot build '/nix/store/zrmd0229pqsxi76nc4mqj3xhm1mgcv3h-nixos-system-homer-26.11.20260719.241313f.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/92amxjssrn2aci6nqw71zjcyqmn7dhb8-nixos-system-homer-26.11.20260719.241313f
```
and from the full logs:
```
Successfully built paperwork-2.2.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperwork-2.2.5-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed paperwork-2.2.5-py3-none-any.whl
Data version doesn't match (-1 != 2). Forcing full sync
[WARNING] [openpaperwork_core.config.backend.configparser] Cannot load configuration 'file:///build/tmp.NnFlvxE2ft/.config/paperwork2.conf'. File does not exist
Fontconfig error: Cannot load default config file: File not found

(paperwork-gtk:290): Gtk-CRITICAL **: 15:12:22.751: gtk_style_context_add_provider_for_screen: assertion 'GDK_IS_SCREEN (screen)' failed
(paperwork-gtk:290): Gtk-CRITICAL **: 15:12:22.752: gtk_icon_theme_get_for_screen: assertion 'GDK_IS_SCREEN (screen)' failed
(paperwork-gtk:290): Gtk-CRITICAL **: 15:12:22.750: gtk_style_context_add_provider_for_screen: assertion 'GDK_IS_SCREEN (screen)' failed

/nix/store/83jyhmxpxmpvl0k1cjml2z5nq7aa72ra-python3.14-openpaperwork-gtk-2.2.5/lib/python3.14/site-packages/openpaperwork_gtk/resources.py:88: Warning: invalid (NULL) pointer instance
  Handy.init()
/nix/store/83jyhmxpxmpvl0k1cjml2z5nq7aa72ra-python3.14-openpaperwork-gtk-2.2.5/lib/python3.14/site-packages/openpaperwork_gtk/resources.py:88: Warning: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
  Handy.init()
/nix/store/83jyhmxpxmpvl0k1cjml2z5nq7aa72ra-python3.14-openpaperwork-gtk-2.2.5/lib/python3.14/site-packages/openpaperwork_gtk/resources.py:88: Warning: g_object_get: assertion 'G_IS_OBJECT (object)' failed
  Handy.init()

(paperwork-gtk:290): Gtk-CRITICAL **: 15:12:22.751: gtk_style_context_add_provider_for_screen: assertion 'GDK_IS_SCREEN (screen)' failed

(paperwork-gtk:290): Gtk-CRITICAL **: 15:12:22.752: gtk_icon_theme_get_for_screen: assertion 'GDK_IS_SCREEN (screen)' failed

(paperwork-gtk:290): Gtk-CRITICAL **: 15:12:22.752: gtk_icon_theme_add_resource_path: assertion 'GTK_IS_ICON_THEME (icon_theme)' failed
[WARNING] [openpaperwork_gtk.resources   ] Cannot apply CSS: Gdk.Screen.get_default() returned None
[WARNING] [openpaperwork_gtk.resources   ] Cannot apply CSS: Gdk.Screen.get_default() returned None
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.window] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot apply CSS: Gdk.Screen.get_default() returned None
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.docview] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.docview.pageadd.buttons] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.docview.pageadd.source_popover] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot apply CSS: Gdk.Screen.get_default() returned None
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.doclist] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.exporter] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.docproperties] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.docproperties] Failed to load widget tree
[WARNING] [paperwork_backend.index.whoosh] Failed to open index 'file:///nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/share/paperwork2/workdir_data/papers_Vbb6V04J/index': Index 'MAIN' does not exist in FileStorage('/nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/share/paperwork2/workd>
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.search.field] Failed to load widget tree
[WARNING] [paperwork_backend.pyocr       ] Locale is C. Assuming english !
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.pageeditor] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.actions.page.move_to_doc] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot apply CSS: Gdk.Screen.get_default() returned None
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.docview.pageinfo] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.docview.pageinfo.actions] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.search.suggestions] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[WARNING] [openpaperwork_gtk.resources   ] Cannot apply CSS: Gdk.Screen.get_default() returned None
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [paperwork_gtk.mainwindow.docview.pageinfo.layout_settings] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot apply CSS: Gdk.Screen.get_default() returned None
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[ERROR ] [openpaperwork_gtk.widgets.progress] Failed to load widget tree
[WARNING] [openpaperwork_gtk.resources   ] Cannot load widget tree: Gdk.Screen.get_default() returned None
[WARNING] [openpaperwork_gtk.uncaught_exception] Failed to load widget tree
[ERROR ] [openpaperwork_core.logs.print ] === UNCAUGHT EXCEPTION ===
Traceback (most recent call last):
  File "/nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/bin/paperwork-gtk", line 8, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/lib/python3.14/site-packages/paperwork_gtk/main.py", line 236, in main
    main_main(sys.argv[1:])
    ~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/lib/python3.14/site-packages/paperwork_gtk/main.py", line 230, in main_main
    core.call_all("cmd_run", console, args)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nhpmkxbhwah2p3xz38k4czja5hlj49hr-python3.14-openpaperwork-core-2.2.5/lib/python3.14/site-packages/openpaperwork_core/__init__.py", line 406, in call_all
    callback(*args, **kwargs)
    ~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/lib/python3.14/site-packages/paperwork_gtk/cmd/install.py", line 155, in cmd_run
    self._install(console, icon_base_dir, data_base_dir)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4rwd3dmwja2mbqhy5zcgcny8h96h45gx-paperwork-2.2.5/lib/python3.14/site-packages/paperwork_gtk/cmd/install.py", line 44, in _install
    assert PKG_RESOURCES_AVAILABLE
           ^^^^^^^^^^^^^^^^^^^^^^^
AssertionError
[ERROR ] [openpaperwork_core.logs.print ] ==========================
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.1.0, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@aszlig
@symphorien

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544605
