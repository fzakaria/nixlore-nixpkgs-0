From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyeffects: 7.2.5 -> 8.0.3
Date: Tue, 18 Nov 2025 21:20:30 +0000
Message-ID: <460185.c3549536014@nixpkgs.nixlore.dev>
In-Reply-To: <460185@nixpkgs.nixlore.dev>
References: <460185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460185#issuecomment-3549536014
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LovingMelody this is a separate issue.
Adding `llvmPackages.openmp` to `buildInputs` should get you farther into the build, but it will still fail with:
```
> Error while scanning dependencies for /build/source/build/src/easyeffects_db_deepfilternet.cpp:
> In file included from /build/source/build/src/easyeffects_db_deepfilternet.cpp:4:
> In file included from /build/source/build/src/easyeffects_db_deepfilternet.h:6:
> In file included from /build/source/src/kconfig_base_ee.hpp:22:
> In file included from /nix/store/19j3w62njwssr57v2m9i2kl5a67qslwv-kconfig-6.20.0-dev/include/KF6/KConfigGui/kconfigskeleton.h:14:
> In file included from /nix/store/19j3w62njwssr57v2m9i2kl5a67qslwv-kconfig-6.20.0-dev/include/KF6/KConfigCore/kcoreconfigskeleton.h:15:
> In file included from /nix/store/19j3w62njwssr57v2m9i2kl5a67qslwv-kconfig-6.20.0-dev/include/KF6/KConfigCore/kconfiggroup.h:14:
> In file included from /nix/store/19j3w62njwssr57v2m9i2kl5a67qslwv-kconfig-6.20.0-dev/include/KF6/KConfigCore/kconfigbase.h:16:
> In file included from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore/QStringList:1:
> /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore/qstringlist.h:5:10: fatal error: 'QtCore/qlist.h' file not found
> [197/594] Building CXX object src/CMakeFiles/ee_presetsplugin.dir/ee_presetsplugin_ee_presetsPlugin.cpp.o
> [198/594] Building CXX object src/CMakeFiles/ee_pipelineplugin.dir/ee_pipelineplugin_ee_pipelinePlugin.cpp.o
> [199/594] Building CXX object src/CMakeFiles/ee_tags_plugin_nameplugin.dir/ee_tags_plugin_nameplugin_ee_tags_plugin_namePlugin.cpp.o
> [200/594] Building CXX object src/CMakeFiles/ee_databaseplugin.dir/ee_databaseplugin_ee_databasePlugin.cpp.o
> [201/594] Building CXX object src/CMakeFiles/ee_pipewireplugin.dir/ee_pipewireplugin_ee_pipewirePlugin.cpp.o
> [202/594] Building CXX object src/CMakeFiles/ee_autostartplugin.dir/ee_autostartplugin_ee_autostartPlugin.cpp.o
> ninja: build stopped: subcommand failed.
```
