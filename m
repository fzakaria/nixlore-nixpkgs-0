From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gimp:_3.0.6_=E2=86=92_3.0.8?=
Date: Wed, 04 Feb 2026 11:01:20 +0000
Message-ID: <484971.c3846759517@nixpkgs.nixlore.dev>
In-Reply-To: <484971@nixpkgs.nixlore.dev>
References: <484971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484971#issuecomment-3846759517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After cherry-picking the patches, it continues to fail:
```
17/18 gimp:app / save-and-export                     FAIL           23.10s   exit status 1
>>> GIMP_GLOBAL_SOURCE_ROOT=/build/gimp-3.0.8 GIMP_GLOBAL_BUILD_ROOT=/build/gimp-3.0.8/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/build/gimp-3.0.8/build/libgimpwidgets:/build/gimp-3.0.8/build/libgimpthumb:/build/gimp-3.0.8/build/libgimpmodule:/build/gimp-3.0.8/build/libgimpmath:/build/gimp-3.0.8/build/libgimpconfig:/build/gimp-3.0.8/build/libgimpcolor:/build/gimp-3.0.8/build/libgimpbase:/build/gimp-3.0.8/build/libgimp GIMP_TESTING_MENUS_PATH=/build/gimp-3.0.8/build/menus:/build/gimp-3.0.8/menus GIMP3_LOCALEDIR=/build/gimp-3.0.8/build/po-plug-ins GIMP_TESTING_PLUGINDIRS=/build/gimp-3.0.8/build/plug-ins:/build/gimp-3.0.8/build/plug-ins/python:/build/gimp-3.0.8/build/plug-ins/common/test-plug-ins/ GI_TYPELIB_PATH=/build/gimp-3.0.8/build/libgimp:/nix/store/8sjhgxdhh1agvmvnmnascrirwyqvv90l-gimp-3.0.8/lib/girepository-1.0/:/nix/store/fgzpllmvbk3l258j0f3ib7k44lksbqnp-glib-2.86.3/lib/girepository-1.0:/nix/store/njkxckivma0x8j25pkm990z0vi0v4wdc-at-spi2-core-2.58.2/lib/girepository-1.0:/nix/store/izs6bs8fflbyg7djv7p1c753jyinxvx3-gdk-pixbuf-2.44.4/lib/girepository-1.0:/nix/store/ardc48431c6fl1wjqcvjdngp2wd7aqpq-gsettings-desktop-schemas-49.1/lib/girepository-1.0:/nix/store/vcxhs9a9ywm72vcxci2rfjgrmqw32mdl-harfbuzz-12.3.0/lib/girepository-1.0:/nix/store/pv79l02aklsd6sjh9wxrs9ip3k0a5rln-pango-1.57.0/lib/girepository-1.0:/nix/store/cg89xd93ldyjwxjw05zzpgs1yr3nzj9c-gtk+3-3.24.51/lib/girepository-1.0:/nix/store/cpfmyd7q4v4vz3b02x1c8ym2303xw6ll-librsvg-2.61.3/lib/girepository-1.0:/nix/store/mzamkswqv7dwd17hcgbws25c266dyjb0-gobject-introspection-wrapped-1.86.0/lib/girepository-1.0:/nix/store/1rpz7d45m98k1hdrxjy7p9ip0yqfzklv-gobject-introspection-1.86.0/lib/girepository-1.0:/nix/store/1nra10nr6z89sx7z3wa5rkgcl6vl77xj-appstream-1.0.4/lib/girepository-1.0:/nix/store/kfxr1ss5fj39qjxgxk83r4pf7xrachnf-babl-0.1.120/lib/girepository-1.0:/nix/store/fpg44ywlmgfrq572v55ajp6x3nfw7phw-json-glib-1.10.8/lib/girepository-1.0:/nix/store/ynxi6qirnf399vsfjvpa97578rgrsfwn-gegl-0.4.64/lib/girepository-1.0:/nix/store/n2i3mvcgg6ki40y1my02qnrhiaw75gc1-gexiv2-0.14.6/lib/girepository-1.0:/nix/store/ygqik3h8w30i49idvbqax94blb4p9ywx-libgudev-238/lib/girepository-1.0 GIMP_PYTHON_WITH_GI=/nix/store/j2a7dphqj8i64pm1sj7mj82zlx69js9m-python3-3.13.11-env/bin/python3 GIMP_TESTING_INTERPRETER_DIRS=/build/gimp-3.0.8/build/plug-ins/python/:/build/gimp-3.0.8/build/extensions/ GIMP_SELF_IN_BUILD=/build/gimp-3.0.8/build/app/gimp-console-3.0 GIMP_TESTING_ABS_TOP_SRCDIR=/build/gimp-3.0.8 MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GIMP_TESTING_ABS_TOP_BUILDDIR=/build/gimp-3.0.8/build MALLOC_PERTURB_=47 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 GIMP3_SYSCONFDIR=/build/gimp-3.0.8/etc GIMP_TESTING_ENVIRON_DIRS=/build/gimp-3.0.8/build/data/environ/ /bin/sh /build/gimp-3.0.8/tools/run_test_env.sh /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13 /build/gimp-3.0.8/libgimp/tests/libgimp-run-python-test.py /build/gimp-3.0.8/tools/in-build-gimp.py /build/gimp-3.0.8/app/tests/test-save-and-export.py
 ✀  
stdout:
INFO: temporary GIMP configuration directory: /build/gimp-3.0.8/build/.GIMP3-build-config-5xki5c
RUNNING: /build/gimp-3.0.8/build/app/gimp-console-3.0 -nis --batch-interpreter python-fu-eval -b import os; import sys; sys.path.insert(0, '/build/gimp-3.0.8/libgimp/tests'); from pygimp.utils import gimp_assert;
import pygimp.utils; pygimp.utils.gimp_test_filename = '/build/gimp-3.0.8/app/tests/test-save-and-export.py'
# NOTE: these tests were originally mostly supposed to be GUI tests, but
# the early tests were much too flimsy. And to be fair, they were not
# proper GUI tests either, as they would hack-call some core functions,
# but without actually loading the full process and clicking on buttons
# or actually interacting with the interface.
# These replacement tests are further away since they use the public API
# (but this one does use core code too!).
#
# Now the ideal implementation would use dedicated GUI testing
# frameworks, which actually simulate human interactions with GUI
# applications through automated scripts. When we'll have these, we may
# replace the below tests.

tmpdir = Gimp.temp_directory()

# Tests that the URIs are correct for a newly created image.
image = Gimp.Image.new(800, 600, Gimp.ImageBaseType.RGB)
#Gimp.Display.new(image)
gimp_assert("New image has no file associated", image.get_xcf_file() is None)
gimp_assert("New image has no imported file", image.get_imported_file() is None);
gimp_assert("New image has no exported file", image.get_exported_file() is None);
image.delete()


# Tests that GimpImage URIs are correct for an XCF file that has just been opened.
path  = os.path.join(os.environ['GIMP_TESTING_ABS_TOP_SRCDIR'],
                     'app/tests/files/gimp-2-6-file.xcf')
gimp_assert("XCF file to load exists", GLib.file_test(path, GLib.FileTest.EXISTS))
file  = Gio.File.new_for_path(path)
image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, file)
gimp_assert("Loaded XCF's file equals the loaded file", image.get_xcf_file().equal(file));
gimp_assert("Loaded XCF has no imported file", image.get_imported_file() is None);
gimp_assert("Loaded XCF has no exported file", image.get_exported_file() is None);


# Tests that the URIs are correct for an image that has been imported and then saved.
path = os.path.join(tmpdir, 'gimp-test.xcf')
saved_file = Gio.File.new_for_path(path)
gimp_assert(f"Making sure {path} does not exists", not GLib.file_test(path, GLib.FileTest.EXISTS))
Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, saved_file, None)
gimp_assert("XCF file was properly saved", GLib.file_test(path, GLib.FileTest.EXISTS))
gimp_assert("Saved XCF's file is correct", image.get_xcf_file().equal(saved_file));
gimp_assert("Saved XCF has no imported file", image.get_imported_file() is None);
gimp_assert("Saved XCF has no exported file", image.get_exported_file() is None);


# Tests that the URIs for an exported, newly created file are correct.
path = os.path.join(tmpdir, 'gimp-test.png')
exported_file  = Gio.File.new_for_path(path)
gimp_assert(f"Making sure {path} does not exists", not GLib.file_test(path, GLib.FileTest.EXISTS))
Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, exported_file, None)
gimp_assert("PNG file was properly saved", GLib.file_test(path, GLib.FileTest.EXISTS))
gimp_assert("Exported image's file still equals the saved file", image.get_xcf_file().equal(saved_file));
gimp_assert("Exported image has no imported file", image.get_imported_file() is None);
gimp_assert("Exported image's exported file is correct", image.get_exported_file().equal(exported_file));

saved_file.delete()
exported_file.delete()
image.delete()


# Tests that URIs are correct for an imported image.
path  = os.path.join(os.environ['GIMP_TESTING_ABS_TOP_BUILDDIR'],
                     'gimp-data/images/logo/gimp64x64.png')
gimp_assert("Image file to import exists", GLib.file_test(path, GLib.FileTest.EXISTS))
file  = Gio.File.new_for_path(path)
image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, file)
gimp_assert("Imported image has no file associated", image.get_xcf_file() is None)
gimp_assert("Imported image's imported file equals the loaded file", image.get_imported_file().equal(file));
gimp_assert("Imported image has no exported file", image.get_exported_file() is None);


# Tests that after a XCF file was imported then exported, the import URI is cleared.
# An image can not be considered both imported and exported at the same time.
gimp_assert(f"Making sure {exported_file.peek_path()} does not exists",
            not GLib.file_test(exported_file.peek_path(), GLib.FileTest.EXISTS))
Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, exported_file, None)
gimp_assert("Imported then exported image has no file associated", image.get_xcf_file() is None)
gimp_assert("Imported then exported image has no imported file", image.get_imported_file() is None)
gimp_assert("Imported then exported image has a correct exported file", image.get_exported_file().equal(exported_file))

exported_file.delete()
image.delete()
 --quit
Command failed with exit code 64: ['/build/gimp-3.0.8/build/app/gimp-console-3.0', '-nis', '--batch-interpreter', 'python-fu-eval', '-b', 'import os; import sys; sys.path.insert(0, \'/build/gimp-3.0.8/libgimp/tests\'); from pygimp.utils import gimp_assert;\nimport pygimp.utils; pygimp.utils.gimp_test_filename = \'/build/gimp-3.0.8/app/tests/test-save-and-export.py\'\n# NOTE: these tests were originally mostly supposed to be GUI tests, but\n# the early tests were much too flimsy. And to be fair, they were not\n# proper GUI tests either, as they would hack-call some core functions,\n# but without actually loading the full process and clicking on buttons\n# or actually interacting with the interface.\n# These replacement tests are further away since they use the public API\n# (but this one does use core code too!).\n#\n# Now the ideal implementation would use dedicated GUI testing\n# frameworks, which actually simulate human interactions with GUI\n# applications through automated scripts. When we\'ll have these, we may\n# replace the below tests.\n\ntmpdir = Gimp.temp_directory()\n\n# Tests that the URIs are correct for a newly created image.\nimage = Gimp.Image.new(800, 600, Gimp.ImageBaseType.RGB)\n#Gimp.Display.new(image)\ngimp_assert("New image has no file associated", image.get_xcf_file() is None)\ngimp_assert("New image has no imported file", image.get_imported_file() is None);\ngimp_assert("New image has no exported file", image.get_exported_file() is None);\nimage.delete()\n\n\n# Tests that GimpImage URIs are correct for an XCF file that has just been opened.\npath  = os.path.join(os.environ[\'GIMP_TESTING_ABS_TOP_SRCDIR\'],\n                     \'app/tests/files/gimp-2-6-file.xcf\')\ngimp_assert("XCF file to load exists", GLib.file_test(path, GLib.FileTest.EXISTS))\nfile  = Gio.File.new_for_path(path)\nimage = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, file)\ngimp_assert("Loaded XCF\'s file equals the loaded file", image.get_xcf_file().equal(file));\ngimp_assert("Loaded XCF has no imported file", image.get_imported_file() is None);\ngimp_assert("Loaded XCF has no exported file", image.get_exported_file() is None);\n\n\n# Tests that the URIs are correct for an image that has been imported and then saved.\npath = os.path.join(tmpdir, \'gimp-test.xcf\')\nsaved_file = Gio.File.new_for_path(path)\ngimp_assert(f"Making sure {path} does not exists", not GLib.file_test(path, GLib.FileTest.EXISTS))\nGimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, saved_file, None)\ngimp_assert("XCF file was properly saved", GLib.file_test(path, GLib.FileTest.EXISTS))\ngimp_assert("Saved XCF\'s file is correct", image.get_xcf_file().equal(saved_file));\ngimp_assert("Saved XCF has no imported file", image.get_imported_file() is None);\ngimp_assert("Saved XCF has no exported file", image.get_exported_file() is None);\n\n\n# Tests that the URIs for an exported, newly created file are correct.\npath = os.path.join(tmpdir, \'gimp-test.png\')\nexported_file  = Gio.File.new_for_path(path)\ngimp_assert(f"Making sure {path} does not exists", not GLib.file_test(path, GLib.FileTest.EXISTS))\nGimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, exported_file, None)\ngimp_assert("PNG file was properly saved", GLib.file_test(path, GLib.FileTest.EXISTS))\ngimp_assert("Exported image\'s file still equals the saved file", image.get_xcf_file().equal(saved_file));\ngimp_assert("Exported image has no imported file", image.get_imported_file() is None);\ngimp_assert("Exported image\'s exported file is correct", image.get_exported_file().equal(exported_file));\n\nsaved_file.delete()\nexported_file.delete()\nimage.delete()\n\n\n# Tests that URIs are correct for an imported image.\npath  = os.path.join(os.environ[\'GIMP_TESTING_ABS_TOP_BUILDDIR\'],\n                     \'gimp-data/images/logo/gimp64x64.png\')\ngimp_assert("Image file to import exists", GLib.file_test(path, GLib.FileTest.EXISTS))\nfile  = Gio.File.new_for_path(path)\nimage = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, file)\ngimp_assert("Imported image has no file associated", image.get_xcf_file() is None)\ngimp_assert("Imported image\'s imported file equals the loaded file", image.get_imported_file().equal(file));\ngimp_assert("Imported image has no exported file", image.get_exported_file() is None);\n\n\n# Tests that after a XCF file was imported then exported, the import URI is cleared.\n# An image can not be considered both imported and exported at the same time.\ngimp_assert(f"Making sure {exported_file.peek_path()} does not exists",\n            not GLib.file_test(exported_file.peek_path(), GLib.FileTest.EXISTS))\nGimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, exported_file, None)\ngimp_assert("Imported then exported image has no file associated", image.get_xcf_file() is None)\ngimp_assert("Imported then exported image has no imported file", image.get_imported_file() is None)\ngimp_assert("Imported then exported image has a correct exported file", image.get_exported_file().equal(exported_file))\n\nexported_file.delete()\nimage.delete()\n', '--quit']
stderr:
Failed to parse tag cache: No such file or directory
/build/gimp-3.0.8/build/app/gimp-console-3.0: LibGimpBase-WARNING: gimp: gimp_wire_read(): unexpected EOF
/build/gimp-3.0.8/build/plug-ins/script-fu/script-fu: fatal error: Segmentation fault
GIMP-Error: Plug-in crashed: "script-fu"
(/build/gimp-3.0.8/build/plug-ins/script-fu/script-fu)

The dying plug-in may have messed up GIMP's internal state. You may want to save your images and restart GIMP to be on the safe side.

GIMP-Warning: Welcome to GIMP 3.0.8!

batch command experienced a calling error:
Traceback (most recent call last):
  File "/build/gimp-3.0.8/build/plug-ins/python/python-eval/python-eval.py", line 42, in code_eval
    exec(code, globals())
    ~~~~^^^^^^^^^^^^^^^^^
  File "<string>", line 71, in <module>
AttributeError: 'NoneType' object has no attribute 'equal'

Stopping at failing batch command [0]: import os; import sys; sys.path.insert(0, '/build/gimp-3.0.8/libgimp/tests'); from pygimp.utils import gimp_assert;
import pygimp.utils; pygimp.utils.gimp_test_filename = '/build/gimp-3.0.8/app/tests/test-save-and-export.py'
# NOTE: these tests were originally mostly supposed to be GUI tests, but
# the early tests were much too flimsy. And to be fair, they were not
# proper GUI tests either, as they would hack-call some core functions,
# but without actually loading the full process and clicking on buttons
# or actually interacting with the interface.
# These replacement tests are further away since they use the public API
# (but this one does use core code too!).
#
# Now the ideal implementation would use dedicated GUI testing
# frameworks, which actually simulate human interactions with GUI
# applications through automated scripts. When we'll have these, we may
# replace the below tests.

tmpdir = Gimp.temp_directory()

# Tests that the URIs are correct for a newly created image.
image = Gimp.Image.new(800, 600, Gimp.ImageBaseType.RGB)
#Gimp.Display.new(image)
gimp_assert("New image has no file associated", image.get_xcf_file() is None)
gimp_assert("New image has no imported file", image.get_imported_file() is None);
gimp_assert("New image has no exported file", image.get_exported_file() is None);
image.delete()


# Tests that GimpImage URIs are correct for an XCF file that has just been opened.
path  = os.path.join(os.environ['GIMP_TESTING_ABS_TOP_SRCDIR'],
                     'app/tests/files/gimp-2-6-file.xcf')
gimp_assert("XCF file to load exists", GLib.file_test(path, GLib.FileTest.EXISTS))
file  = Gio.File.new_for_path(path)
image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, file)
gimp_assert("Loaded XCF's file equals the loaded file", image.get_xcf_file().equal(file));
gimp_assert("Loaded XCF has no imported file", image.get_imported_file() is None);
gimp_assert("Loaded XCF has no exported file", image.get_exported_file() is None);


# Tests that the URIs are correct for an image that has been imported and then saved.
path = os.path.join(tmpdir, 'gimp-test.xcf')
saved_file = Gio.File.new_for_path(path)
gimp_assert(f"Making sure {path} does not exists", not GLib.file_test(path, GLib.FileTest.EXISTS))
Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, saved_file, None)
gimp_assert("XCF file was properly saved", GLib.file_test(path, GLib.FileTest.EXISTS))
gimp_assert("Saved XCF's file is correct", image.get_xcf_file().equal(saved_file));
gimp_assert("Saved XCF has no imported file", image.get_imported_file() is None);
gimp_assert("Saved XCF has no exported file", image.get_exported_file() is None);


# Tests that the URIs for an exported, newly created file are correct.
path = os.path.join(tmpdir, 'gimp-test.png')
exported_file  = Gio.File.new_for_path(path)
gimp_assert(f"Making sure {path} does not exists", not GLib.file_test(path, GLib.FileTest.EXISTS))
Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, exported_file, None)
gimp_assert("PNG file was properly saved", GLib.file_test(path, GLib.FileTest.EXISTS))
gimp_assert("Exported image's file still equals the saved file", image.get_xcf_file().equal(saved_file));
gimp_assert("Exported image has no imported file", image.get_imported_file() is None);
gimp_assert("Exported image's exported file is correct", image.get_exported_file().equal(exported_file));

saved_file.delete()
exported_file.delete()
image.delete()


# Tests that URIs are correct for an imported image.
path  = os.path.join(os.environ['GIMP_TESTING_ABS_TOP_BUILDDIR'],
                     'gimp-data/images/logo/gimp64x64.png')
gimp_assert("Image file to import exists", GLib.file_test(path, GLib.FileTest.EXISTS))
file  = Gio.File.new_for_path(path)
image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, file)
gimp_assert("Imported image has no file associated", image.get_xcf_file() is None)
gimp_assert("Imported image's imported file equals the loaded file", image.get_imported_file().equal(file));
gimp_assert("Imported image has no exported file", image.get_exported_file() is None);


# Tests that after a XCF file was imported then exported, the import URI is cleared.
# An image can not be considered both imported and exported at the same time.
gimp_assert(f"Making sure {exported_file.peek_path()} does not exists",
            not GLib.file_test(exported_file.peek_path(), GLib.FileTest.EXISTS))
Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, exported_file, None)
gimp_assert("Imported then exported image has no file associated", image.get_xcf_file() is None)
gimp_assert("Imported then exported image has no imported file", image.get_imported_file() is None)
gimp_assert("Imported then exported image has a correct exported file", image.get_exported_file().equal(exported_file))

exported_file.delete()
image.delete()

GIMP-Error: Failed to save data:

You have a writable data folder configured, but this folder is not part of your data search path. You probably edited the gimprc file manually, please fix it in the Preferences dialog's 'Folders' section.

INFO: a stray image seems to have been left around by a plug-in: "[Untitled]"
(gimp:55654): Gimp-Core-WARNING **: 10:49:35.042: gimp_finalize: list of contexts not empty upon exit (2 contexts left)

stale context: (null) (of type GimpStrokeOptions)
stale context: PDB Context (of type GimpPDBContext)
Traceback (most recent call last):
  File "/build/gimp-3.0.8/libgimp/tests/libgimp-run-python-test.py", line 35, in <module>
    subprocess.run([sys.executable, GIMP_EXE, "-nis", "--batch-interpreter", "python-fu-eval", "-b", cmd, "--quit"], check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13', '/build/gimp-3.0.8/tools/in-build-gimp.py', '-nis', '--batch-interpreter', 'python-fu-eval', '-b', 'import os; import sys; sys.path.insert(0, \'/build/gimp-3.0.8/libgimp/tests\'); from pygimp.utils import gimp_assert;\nimport pygimp.utils; pygimp.utils.gimp_test_filename = \'/build/gimp-3.0.8/app/tests/test-save-and-export.py\'\n# NOTE: these tests were originally mostly supposed to be GUI tests, but\n# the early tests were much too flimsy. And to be fair, they were not\n# proper GUI tests either, as they would hack-call some core functions,\n# but without actually loading the full process and clicking on buttons\n# or actually interacting with the interface.\n# These replacement tests are further away since they use the public API\n# (but this one does use core code too!).\n#\n# Now the ideal implementation would use dedicated GUI testing\n# frameworks, which actually simulate human interactions with GUI\n# applications through automated scripts. When we\'ll have these, we may\n# replace the below tests.\n\ntmpdir = Gimp.temp_directory()\n\n# Tests that the URIs are correct for a newly created image.\nimage = Gimp.Image.new(800, 600, Gimp.ImageBaseType.RGB)\n#Gimp.Display.new(image)\ngimp_assert("New image has no file associated", image.get_xcf_file() is None)\ngimp_assert("New image has no imported file", image.get_imported_file() is None);\ngimp_assert("New image has no exported file", image.get_exported_file() is None);\nimage.delete()\n\n\n# Tests that GimpImage URIs are correct for an XCF file that has just been opened.\npath  = os.path.join(os.environ[\'GIMP_TESTING_ABS_TOP_SRCDIR\'],\n                     \'app/tests/files/gimp-2-6-file.xcf\')\ngimp_assert("XCF file to load exists", GLib.file_test(path, GLib.FileTest.EXISTS))\nfile  = Gio.File.new_for_path(path)\nimage = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, file)\ngimp_assert("Loaded XCF\'s file equals the loaded file", image.get_xcf_file().equal(file));\ngimp_assert("Loaded XCF has no imported file", image.get_imported_file() is None);\ngimp_assert("Loaded XCF has no exported file", image.get_exported_file() is None);\n\n\n# Tests that the URIs are correct for an image that has been imported and then saved.\npath = os.path.join(tmpdir, \'gimp-test.xcf\')\nsaved_file = Gio.File.new_for_path(path)\ngimp_assert(f"Making sure {path} does not exists", not GLib.file_test(path, GLib.FileTest.EXISTS))\nGimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, saved_file, None)\ngimp_assert("XCF file was properly saved", GLib.file_test(path, GLib.FileTest.EXISTS))\ngimp_assert("Saved XCF\'s file is correct", image.get_xcf_file().equal(saved_file));\ngimp_assert("Saved XCF has no imported file", image.get_imported_file() is None);\ngimp_assert("Saved XCF has no exported file", image.get_exported_file() is None);\n\n\n# Tests that the URIs for an exported, newly created file are correct.\npath = os.path.join(tmpdir, \'gimp-test.png\')\nexported_file  = Gio.File.new_for_path(path)\ngimp_assert(f"Making sure {path} does not exists", not GLib.file_test(path, GLib.FileTest.EXISTS))\nGimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, exported_file, None)\ngimp_assert("PNG file was properly saved", GLib.file_test(path, GLib.FileTest.EXISTS))\ngimp_assert("Exported image\'s file still equals the saved file", image.get_xcf_file().equal(saved_file));\ngimp_assert("Exported image has no imported file", image.get_imported_file() is None);\ngimp_assert("Exported image\'s exported file is correct", image.get_exported_file().equal(exported_file));\n\nsaved_file.delete()\nexported_file.delete()\nimage.delete()\n\n\n# Tests that URIs are correct for an imported image.\npath  = os.path.join(os.environ[\'GIMP_TESTING_ABS_TOP_BUILDDIR\'],\n                     \'gimp-data/images/logo/gimp64x64.png\')\ngimp_assert("Image file to import exists", GLib.file_test(path, GLib.FileTest.EXISTS))\nfile  = Gio.File.new_for_path(path)\nimage = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, file)\ngimp_assert("Imported image has no file associated", image.get_xcf_file() is None)\ngimp_assert("Imported image\'s imported file equals the loaded file", image.get_imported_file().equal(file));\ngimp_assert("Imported image has no exported file", image.get_exported_file() is None);\n\n\n# Tests that after a XCF file was imported then exported, the import URI is cleared.\n# An image can not be considered both imported and exported at the same time.\ngimp_assert(f"Making sure {exported_file.peek_path()} does not exists",\n            not GLib.file_test(exported_file.peek_path(), GLib.FileTest.EXISTS))\nGimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, exported_file, None)\ngimp_assert("Imported then exported image has no file associated", image.get_xcf_file() is None)\ngimp_assert("Imported then exported image has no imported file", image.get_imported_file() is None)\ngimp_assert("Imported then exported image has a correct exported file", image.get_exported_file().equal(exported_file))\n\nexported_file.delete()\nimage.delete()\n', '--quit']' returned non-zero exit status 64.


18/18 gimp:libgimp+C / unit                          OK              6.39s

Summary of Failures:

17/18 gimp:app / save-and-export             FAIL           23.10s   exit status 1
```
