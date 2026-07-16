From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Melos : Error: Could not find your work
Date: Thu, 16 Jul 2026 01:40:56 +0000
Message-ID: <542188.c4987201635@nixpkgs.nixlore.dev>
In-Reply-To: <542188@nixpkgs.nixlore.dev>
References: <542188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542188#issuecomment-4987201635
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we face very strange behavior.
On my side, I tested it on a personal project: https://github.com/onyx-lyon1/onyx.
I get no problem bootstrapping and using `--help`.
```bash
$ /nix/store/04bzbhp65x4fcm6mqqzfd4y7w4j0iadl-melos-8.2.0/bin/melos --help
---------------------------------------------------------
| You are running a local development version of melos. |
---------------------------------------------------------

A CLI tool for managing Dart & Flutter projects with multiple packages.

To get started with Melos, run "melos init".

Usage: melos <command> [arguments]

Global options:
-h, --help        Print this usage information.
    --verbose     Enable verbose logging.
    --sdk-path    Path to the Dart/Flutter SDK that should be used. This command line option has precedence over the `sdkPath` option in the `pubspec.yaml` configuration file and the `MELOS_SDK_PATH` environment variable. To use the system-wide SDK, provide the special
                  value "auto".

Available commands:
  analyze     Analyzes all packages in your project for potential issues in a single run. Optionally configure severity levels. Supports all package filtering options.
  bootstrap   Initialize the workspace, link local packages together and install remaining package dependencies. Supports all package filtering options.
  clean       Clean this workspace and all packages. This deletes the temporary pub & ide files such as ".packages" & ".flutter-plugins". Supports all package filtering options.
  exec        Execute an arbitrary command in each package. Supports all package filtering options.
  format      Idiomatically format Dart source code.
  init        Initialize a new Melos workspace.
  list        List local packages in various output formats. Supports all package filtering options.
  publish     Publish any unpublished packages or package versions in your repository to pub.dev. Dry run is on by default.
  run         Run a script by name defined in the workspace pubspec.yaml config file.
  test        Run `flutter test`/`dart test` for all packages in the workspace that have a test/ directory, in a single run. Supports all package filtering options.
  version     Automatically version and generate changelogs based on the Conventional Commits specification. Supports all package filtering options.

Run "melos help <command>" for more information about a command.
```
If I run de --help outside of a project, you are right; I get no project like you
```bash
$ /nix/store/04bzbhp65x4fcm6mqqzfd4y7w4j0iadl-melos-8.2.0/bin/melos --help
---------------------------------------------------------
| You are running a local development version of melos. |
---------------------------------------------------------

Error: Could not find your work  
```
for bootstrapping
```bash
$ /nix/store/04bzbhp65x4fcm6mqqzfd4y7w4j0iadl-melos-8.2.0/bin/melos bs    
melos bootstrap
  └> /home/eymeric/code_bidouille/projet/oloid/onyx

Running "flutter pub get" in workspace...
[onyx_workspace]: Resolving dependencies...
[onyx_workspace]: Downloading packages...
[onyx_workspace]:   _fe_analyzer_shared 86.0.0 (105.0.0 available)
[onyx_workspace]:   analyzer 8.0.0 (14.1.0 available)
[onyx_workspace]:   animations 2.1.1 (2.2.0 available)
[onyx_workspace]:   archive 4.0.7 (4.0.9 available)
[onyx_workspace]:   async 2.13.0 (2.13.1 available)
[onyx_workspace]:   basic_utils 5.7.0 (5.8.2 available)
[onyx_workspace]:   bloc 9.2.0 (9.2.1 available)
[onyx_workspace]:   build 3.1.0 (4.0.8 available)
[onyx_workspace]:   build_config 1.2.0 (1.3.1 available)
[onyx_workspace]:   build_daemon 4.1.1 (4.1.2 available)
[onyx_workspace]:   build_resolvers 3.0.3 (3.0.4 available)
[onyx_workspace]:   build_runner 2.7.1 (2.15.2 available)
[onyx_workspace]:   build_runner_core 9.3.1 (9.3.2 available)
[onyx_workspace]:   built_value 8.12.1 (8.12.6 available)
[onyx_workspace]:   camera 0.11.3 (0.12.0+2 available)
[onyx_workspace]:   camera_android_camerax 0.6.26+2 (0.7.4+1 available)
[onyx_workspace]:   camera_avfoundation 0.9.22+8 (0.10.2 available)
[onyx_workspace]:   camera_platform_interface 2.12.0 (2.13.1 available)
[onyx_workspace]:   camera_web 0.3.5+3 (0.3.5+4 available)
[onyx_workspace]: > characters 1.4.1 (was 1.4.0)
[onyx_workspace]:   cli_launcher 0.3.2+1 (0.3.3+2 available)
[onyx_workspace]:   cli_util 0.4.2 (0.5.1 available)
[onyx_workspace]:   connectivity_plus 7.0.0 (7.3.0 available)
[onyx_workspace]:   connectivity_plus_platform_interface 2.0.1 (2.1.0 available)
[onyx_workspace]:   coverage 1.15.0 (1.15.1 available)
[onyx_workspace]:   cross_file 0.3.5+1 (0.3.5+4 available)
[onyx_workspace]: ! dart_mappable 4.6.0 from git https://github.com/hatch01/dart_mappable.git at 215adf in packages/dart_mappable (overridden)
[onyx_workspace]: ! dart_mappable_builder 4.6.0 from git https://github.com/hatch01/dart_mappable.git at 215adf in packages/dart_mappable_builder (overridden)
[onyx_workspace]:   dart_style 3.1.2 (3.1.12 available)
[onyx_workspace]:   dbus 0.7.11 (0.7.14 available)
[onyx_workspace]:   desktop_window 0.4.2 (0.4.4 available)
[onyx_workspace]:   dio 5.9.0 (5.10.0 available)
[onyx_workspace]:   dio_cache_interceptor 4.0.5 (4.0.7 available)
[onyx_workspace]:   dio_web_adapter 2.1.1 (2.2.0 available)
[onyx_workspace]:   enough_mail 2.1.6 (2.1.7 available)
[onyx_workspace]:   enough_mail_html 2.0.1 (2.0.2 available)
[onyx_workspace]:   equatable 2.0.8 (2.1.0 available)
[onyx_workspace]:   ffi 2.1.5 (2.2.0 available)
[onyx_workspace]:   file_picker 10.3.8 (11.0.2 available)
[onyx_workspace]:   flutter_file_dialog 3.0.3 (3.3.1 available)
[onyx_workspace]:   flutter_local_notifications 19.5.0 (22.0.1 available)
[onyx_workspace]:   flutter_local_notifications_linux 6.0.0 (8.0.1 available)
[onyx_workspace]:   flutter_local_notifications_platform_interface 9.1.0 (12.0.0 available)
[onyx_workspace]:   flutter_local_notifications_windows 1.0.3 (3.1.1 available)
[onyx_workspace]:   flutter_map 7.0.2 (8.3.1 available)
[onyx_workspace]:   flutter_map_animations 0.8.0 (0.10.0 available)
[onyx_workspace]:   flutter_map_cache 2.0.0+1 (2.1.0 available)
[onyx_workspace]:   flutter_map_location_marker 9.1.1 (10.3.0 available)
[onyx_workspace]:   flutter_map_marker_popup 7.0.0 (8.1.1 available)
[onyx_workspace]:   flutter_plugin_android_lifecycle 2.0.33 (2.0.35 available)
[onyx_workspace]:   flutter_quill 11.5.0 (11.5.1 available)
[onyx_workspace]:   geolocator 13.0.4 (14.0.3 available)
[onyx_workspace]: ! geolocator_android 5.0.2 from git https://github.com/onyx-lyon1/flutter-geolocator.git at 869978 in geolocator_android (overridden)
[onyx_workspace]:   geolocator_apple 2.3.13 (2.3.14 available)
[onyx_workspace]:   geolocator_platform_interface 4.2.6 (4.2.8 available)
[onyx_workspace]:   geolocator_web 4.1.3 (4.1.4 available)
[onyx_workspace]:   hive_ce 2.16.0 (2.19.3 available)
[onyx_workspace]:   home_widget 0.9.0 (0.9.3 available)
[onyx_workspace]: ! http 1.6.0 (overridden)
[onyx_workspace]:   http_cache_core 1.1.3 (1.1.4 available)
[onyx_workspace]:   http_cache_hive_store 5.0.1 (5.1.1 available)
[onyx_workspace]:   image 4.7.2 (4.9.1 available)
[onyx_workspace]: ! intl 0.20.2 (overridden) (0.20.3 available)
[onyx_workspace]:   isolate_channel 0.2.2+1 (0.6.1 available)
[onyx_workspace]:   json_annotation 4.9.0 (4.12.0 available)
[onyx_workspace]: ! json_theme 9.0.2 from git https://github.com/wardbj93/json_theme at 8fdb09 in packages/json_theme (overridden)
[onyx_workspace]:   json_theme_annotation 1.0.3+18 (2.0.0+4 available)
[onyx_workspace]:   latlong2 0.9.1 (0.10.1 available)
[onyx_workspace]:   lints 6.0.0 (6.1.0 available)
[onyx_workspace]:   logger 2.6.2 (2.7.0 available)
[onyx_workspace]:   markdown 7.3.0 (7.3.1 available)
[onyx_workspace]: > matcher 0.12.19 (was 0.12.17) (0.12.20 available)
[onyx_workspace]: > material_color_utilities 0.13.0 (was 0.11.1)
[onyx_workspace]:   melos 7.3.0 (8.2.2 available)
[onyx_workspace]: > meta 1.18.0 (was 1.17.0) (1.19.0 available)
[onyx_workspace]:   mgrs_dart 2.0.0 (3.0.0 available)
[onyx_workspace]:   mustache_template 2.0.3 (2.0.5 available)
[onyx_workspace]:   package_config 2.2.0 (3.0.0 available)
[onyx_workspace]:   path_provider 2.1.5 (2.1.6 available)
[onyx_workspace]:   path_provider_android 2.2.22 (2.3.1 available)
[onyx_workspace]:   path_provider_foundation 2.5.1 (2.6.0 available)
[onyx_workspace]:   path_provider_linux 2.2.1 (2.2.2 available)
[onyx_workspace]:   path_provider_platform_interface 2.1.2 (2.1.3 available)
[onyx_workspace]:   permission_handler 12.0.1 (12.0.3 available)
[onyx_workspace]:   permission_handler_apple 9.4.7 (9.4.10 available)
[onyx_workspace]:   petitparser 7.0.1 (7.0.2 available)
[onyx_workspace]:   pointycastle 3.9.1 (4.0.0 available)
[onyx_workspace]:   posix 6.0.3 (6.5.0 available)
[onyx_workspace]:   proj4dart 2.1.0 (3.0.0 available)
[onyx_workspace]:   screen_brightness 2.1.7 (2.1.11 available)
[onyx_workspace]:   screen_brightness_android 2.1.3 (2.1.6 available)
[onyx_workspace]:   screen_brightness_ios 2.1.2 (2.1.4 available)
[onyx_workspace]:   screen_brightness_macos 2.1.1 (2.1.4 available)
[onyx_workspace]:   screen_brightness_ohos 2.1.2 (2.1.4 available)
[onyx_workspace]:   screen_brightness_platform_interface 2.1.0 (2.1.2 available)
[onyx_workspace]:   screen_brightness_windows 2.1.0 (2.1.2 available)
[onyx_workspace]:   sembast 3.8.6 (3.8.9+1 available)
[onyx_workspace]:   share_plus 12.0.1 (13.2.1 available)
[onyx_workspace]:   share_plus_platform_interface 6.1.0 (7.1.0 available)
[onyx_workspace]:   source_gen 3.1.0 (4.2.3 available)
[onyx_workspace]:   source_span 1.10.1 (1.10.2 available)
[onyx_workspace]:   sqflite 2.4.2 (2.4.3 available)
[onyx_workspace]:   sqflite_android 2.4.2+2 (2.4.3 available)
[onyx_workspace]:   sqflite_common 2.5.6 (2.5.11 available)
[onyx_workspace]:   sqflite_darwin 2.4.2 (2.4.3+1 available)
[onyx_workspace]:   sqflite_platform_interface 2.4.0 (2.4.1 available)
[onyx_workspace]:   synchronized 3.4.0 (3.4.1 available)
[onyx_workspace]: > test 1.31.0 (was 1.26.3) (1.31.2 available)
[onyx_workspace]: > test_api 0.7.11 (was 0.7.7) (0.7.13 available)
[onyx_workspace]: > test_core 0.6.17 (was 0.6.12) (0.6.19 available)
[onyx_workspace]:   timezone 0.10.1 (0.11.1 available)
[onyx_workspace]:   unicode 0.3.1 (1.1.9 available)
[onyx_workspace]:   url_launcher_android 6.3.28 (6.3.32 available)
[onyx_workspace]:   url_launcher_ios 6.3.6 (6.4.1 available)
[onyx_workspace]:   url_launcher_web 2.4.1 (2.4.3 available)
[onyx_workspace]:   uuid 4.5.2 (4.6.0 available)
[onyx_workspace]:   vector_math 2.2.0 (2.4.0 available)
[onyx_workspace]:   vm_service 15.0.2 (15.2.0 available)
[onyx_workspace]:   webview_flutter 4.13.1 (4.14.1 available)
[onyx_workspace]:   webview_flutter_android 4.10.11 (4.13.0 available)
[onyx_workspace]:   webview_flutter_platform_interface 2.14.0 (2.15.1 available)
[onyx_workspace]:   webview_flutter_wkwebview 3.23.5 (3.26.0 available)
[onyx_workspace]:   win32 5.15.0 (6.3.0 available)
[onyx_workspace]:   xml 6.6.1 (7.0.1 available)
[onyx_workspace]:   yaml_edit 2.2.3 (2.2.4 available)
[onyx_workspace]: Changed 7 dependencies!
[onyx_workspace]: 118 packages have newer versions incompatible with dependency constraints.
[onyx_workspace]: Try `flutter pub outdated` for more information.
  > SUCCESS

Generating IntelliJ IDE files...
  > SUCCESS

 -> 8 packages bootstrapped

```
So to conclude, I agree that the help commands, etc., should work outside a project (this bug has been there for a while; I can reproduce it on NixOS 24.11)
For the rest, this seems to work on my side; can you give me the path in your nix store for the Melos you use (`which melos`)
