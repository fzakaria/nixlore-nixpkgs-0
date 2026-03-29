From: "kagurazaka-ayano" <kagurazaka-ayano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mcdreforged
Date: Sun, 29 Mar 2026 00:22:52 +0000
Message-ID: <504548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504548
X-GitHub-Login: kagurazaka-ayano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

add
```nix
pkgs.python314.withPackages (ps:
    with ps; [
      mcdreforged
      apscheduler
      fastapi
      hjson
      requests
      sqlalchemy
      uvicorn
      pytz
      xxhash
      zstandard
      nbtlib
      pydantic
    ]);
```
to environment.systemPackages.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324258291

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gdjlaqrd43biqyp4z4vic2xks9a842j5-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_translation.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating mcdreforged.egg-info
writing mcdreforged.egg-info/PKG-INFO
writing dependency_links to mcdreforged.egg-info/dependency_links.txt
writing entry points to mcdreforged.egg-info/entry_points.txt
writing requirements to mcdreforged.egg-info/requires.txt
writing top-level names to mcdreforged.egg-info/top_level.txt
writing manifest file 'mcdreforged.egg-info/SOURCES.txt'
reading manifest file 'mcdreforged.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'mcdreforged.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build/lib/mcdreforged
copying mcdreforged/mcdr_entrypoint.py -> build/lib/mcdreforged
copying mcdreforged/mcdr_server_args.py -> build/lib/mcdreforged
copying mcdreforged/__init__.py -> build/lib/mcdreforged
copying mcdreforged/mcdr_config.py -> build/lib/mcdreforged
copying mcdreforged/mcdr_server.py -> build/lib/mcdreforged
copying mcdreforged/mcdr_boostrap.py -> build/lib/mcdreforged
copying mcdreforged/mcdr_state.py -> build/lib/mcdreforged
copying mcdreforged/__main__.py -> build/lib/mcdreforged
creating build/lib/mcdreforged/api
copying mcdreforged/api/__init__.py -> build/lib/mcdreforged/api
creating build/lib/mcdreforged/command
copying mcdreforged/command/__init__.py -> build/lib/mcdreforged/command
copying mcdreforged/command/command_source.py -> build/lib/mcdreforged/command
copying mcdreforged/command/command_manager.py -> build/lib/mcdreforged/command
creating build/lib/mcdreforged/preference
copying mcdreforged/preference/__init__.py -> build/lib/mcdreforged/preference
copying mcdreforged/preference/preference_manager.py -> build/lib/mcdreforged/preference
creating build/lib/mcdreforged/cli
copying mcdreforged/cli/cmd_pack.py -> build/lib/mcdreforged/cli
copying mcdreforged/cli/cli_entry.py -> build/lib/mcdreforged/cli
copying mcdreforged/cli/__init__.py -> build/lib/mcdreforged/cli
copying mcdreforged/cli/cmd_pim.py -> build/lib/mcdreforged/cli
copying mcdreforged/cli/cmd_run.py -> build/lib/mcdreforged/cli
copying mcdreforged/cli/cmd_reformat_config.py -> build/lib/mcdreforged/cli
copying mcdreforged/cli/cmd_init.py -> build/lib/mcdreforged/cli
copying mcdreforged/cli/cmd_version.py -> build/lib/mcdreforged/cli
copying mcdreforged/cli/cmd_gendefault.py -> build/lib/mcdreforged/cli
creating build/lib/mcdreforged/process
copying mcdreforged/process/server_process_manager.py -> build/lib/mcdreforged/process
copying mcdreforged/process/__init__.py -> build/lib/mcdreforged/process
creating build/lib/mcdreforged/translation
copying mcdreforged/translation/translation_manager.py -> build/lib/mcdreforged/translation
copying mcdreforged/translation/language_fallback_handler.py -> build/lib/mcdreforged/translation
copying mcdreforged/translation/__init__.py -> build/lib/mcdreforged/translation
copying mcdreforged/translation/translator.py -> build/lib/mcdreforged/translation
copying mcdreforged/translation/functions.py -> build/lib/mcdreforged/translation
copying mcdreforged/translation/translation_text.py -> build/lib/mcdreforged/translation
creating build/lib/mcdreforged/permission
copying mcdreforged/permission/permission_level.py -> build/lib/mcdreforged/permission
copying mcdreforged/permission/__init__.py -> build/lib/mcdreforged/permission
copying mcdreforged/permission/permission_manager.py -> build/lib/mcdreforged/permission
creating build/lib/mcdreforged/handler
copying mcdreforged/handler/server_handler.py -> build/lib/mcdreforged/handler
copying mcdreforged/handler/__init__.py -> build/lib/mcdreforged/handler
copying mcdreforged/handler/abstract_server_handler.py -> build/lib/mcdreforged/handler
copying mcdreforged/handler/server_handler_manager.py -> build/lib/mcdreforged/handler
copying mcdreforged/handler/plugin_provided_server_handler_holder.py -> build/lib/mcdreforged/handler
creating build/lib/mcdreforged/logging
copying mcdreforged/logging/__init__.py -> build/lib/mcdreforged/logging
copying mcdreforged/logging/stream_handler.py -> build/lib/mcdreforged/logging
copying mcdreforged/logging/debug_option.py -> build/lib/mcdreforged/logging
copying mcdreforged/logging/formatter.py -> build/lib/mcdreforged/logging
copying mcdreforged/logging/logger.py -> build/lib/mcdreforged/logging
copying mcdreforged/logging/file_handler.py -> build/lib/mcdreforged/logging
creating build/lib/mcdreforged/minecraft
copying mcdreforged/minecraft/__init__.py -> build/lib/mcdreforged/minecraft
creating build/lib/mcdreforged/plugin
copying mcdreforged/plugin/plugin_registry.py -> build/lib/mcdreforged/plugin
copying mcdreforged/plugin/plugin_factory.py -> build/lib/mcdreforged/plugin
copying mcdreforged/plugin/__init__.py -> build/lib/mcdreforged/plugin
copying mcdreforged/plugin/exception.py -> build/lib/mcdreforged/plugin
copying mcdreforged/plugin/plugin_event.py -> build/lib/mcdreforged/plugin
copying mcdreforged/plugin/operation_result.py -> build/lib/mcdreforged/plugin
copying mcdreforged/plugin/plugin_manager.py -> build/lib/mcdreforged/plugin
...skipping...
adding 'mcdreforged/plugin/plugin_factory.py'
adding 'mcdreforged/plugin/plugin_manager.py'
adding 'mcdreforged/plugin/plugin_registry.py'
adding 'mcdreforged/plugin/builtin/__init__.py'
adding 'mcdreforged/plugin/builtin/python_plugin.py'
adding 'mcdreforged/plugin/builtin/mcdr/__init__.py'
adding 'mcdreforged/plugin/builtin/mcdr/mcdreforged_plugin.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/__init__.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/abort_subcommand.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/check_update_command.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/confirm_subcommand.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/debug_command.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/help_command.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/permission_command.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/plugin_command.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/plugin_command_pim.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/preference_command.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/reload_command.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/server_command.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/status_command.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/sub_command.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/__init__.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/abort_helper.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/confirm_helper.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/exceptions.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/handler_base.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/handler_browse.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/handler_check_update.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/handler_freeze.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/handler_install.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/local_meta_registry.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/pim_utils.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/plugin_requirement_source.py'
adding 'mcdreforged/plugin/builtin/mcdr/commands/pim_internal/texts.py'
adding 'mcdreforged/plugin/installer/__init__.py'
adding 'mcdreforged/plugin/installer/catalogue_access.py'
adding 'mcdreforged/plugin/installer/dependency_resolver.py'
adding 'mcdreforged/plugin/installer/downloader.py'
adding 'mcdreforged/plugin/installer/meta_holder.py'
adding 'mcdreforged/plugin/installer/types.py'
adding 'mcdreforged/plugin/meta/__init__.py'
adding 'mcdreforged/plugin/meta/dependency_walker.py'
adding 'mcdreforged/plugin/meta/metadata.py'
adding 'mcdreforged/plugin/meta/version.py'
adding 'mcdreforged/plugin/si/__init__.py'
adding 'mcdreforged/plugin/si/_simple_config_handler.py'
adding 'mcdreforged/plugin/si/plugin_server_interface.py'
adding 'mcdreforged/plugin/si/server_interface.py'
adding 'mcdreforged/plugin/type/__init__.py'
adding 'mcdreforged/plugin/type/builtin_plugin.py'
adding 'mcdreforged/plugin/type/common.py'
adding 'mcdreforged/plugin/type/directory_plugin.py'
adding 'mcdreforged/plugin/type/multi_file_plugin.py'
adding 'mcdreforged/plugin/type/packed_plugin.py'
adding 'mcdreforged/plugin/type/plugin.py'
adding 'mcdreforged/plugin/type/regular_plugin.py'
adding 'mcdreforged/plugin/type/solo_plugin.py'
adding 'mcdreforged/preference/__init__.py'
adding 'mcdreforged/preference/preference_manager.py'
adding 'mcdreforged/process/__init__.py'
adding 'mcdreforged/process/server_process_manager.py'
adding 'mcdreforged/resources/default_config.yml'
adding 'mcdreforged/resources/default_permission.yml'
adding 'mcdreforged/resources/lang/en_us.yml'
adding 'mcdreforged/resources/lang/zh_cn.yml'
adding 'mcdreforged/resources/lang/zh_tw.yml'
adding 'mcdreforged/translation/__init__.py'
adding 'mcdreforged/translation/functions.py'
adding 'mcdreforged/translation/language_fallback_handler.py'
adding 'mcdreforged/translation/translation_manager.py'
adding 'mcdreforged/translation/translation_text.py'
adding 'mcdreforged/translation/translator.py'
adding 'mcdreforged/utils/__init__.py'
adding 'mcdreforged/utils/class_utils.py'
adding 'mcdreforged/utils/collection_utils.py'
adding 'mcdreforged/utils/exception.py'
adding 'mcdreforged/utils/file_utils.py'
adding 'mcdreforged/utils/function_utils.py'
adding 'mcdreforged/utils/future_utils.py'
adding 'mcdreforged/utils/lazy_item.py'
adding 'mcdreforged/utils/math_utils.py'
adding 'mcdreforged/utils/misc_utils.py'
adding 'mcdreforged/utils/os_utils.py'
adding 'mcdreforged/utils/path_utils.py'
adding 'mcdreforged/utils/replier.py'
adding 'mcdreforged/utils/request_utils.py'
adding 'mcdreforged/utils/resources_utils.py'
adding 'mcdreforged/utils/serializer.py'
adding 'mcdreforged/utils/string_utils.py'
adding 'mcdreforged/utils/text_utils.py'
adding 'mcdreforged/utils/thread_local_storage.py'
adding 'mcdreforged/utils/thread_utils.py'
adding 'mcdreforged/utils/time_utils.py'
adding 'mcdreforged/utils/translation_utils.py'
adding 'mcdreforged/utils/tree_printer.py'
adding 'mcdreforged/utils/yaml_data_storage.py'
adding 'mcdreforged/utils/types/__init__.py'
adding 'mcdreforged/utils/types/json_like.py'
adding 'mcdreforged/utils/types/message.py'
adding 'mcdreforged/utils/types/path_like.py'
adding 'mcdreforged-2.15.7.dist-info/licenses/LICENSE'
adding 'mcdreforged-2.15.7.dist-info/METADATA'
adding 'mcdreforged-2.15.7.dist-info/WHEEL'
adding 'mcdreforged-2.15.7.dist-info/entry_points.txt'
adding 'mcdreforged-2.15.7.dist-info/top_level.txt'
adding 'mcdreforged-2.15.7.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built mcdreforged-2.15.7-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mcdreforged-2.15.7-py3-none-any.whl
  - ruamel-yaml<0.19,~=0.17 not satisfied by version 0.19.1
```
### Additional context

This might be caused by a transitive package being updated to latest version. In mcdreforged repo there is a [commit](https://github.com/MCDReforged/MCDReforged/commit/ae904abe009c9f841fe15206483a684b1dda8227) pinning ruamel-yaml to version <0.19. Adding a overlay for the package or override one of the inputs might solve it as temp solution.

This issue might close itself once the problem in the message of the commit I give above is resolved on mcdreforged's side.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

@Moraxyc

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504548
