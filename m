From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: support cross compilation
Date: Tue, 30 Sep 2025 07:28:45 +0000
Message-ID: <447041.c3350386997@nixpkgs.nixlore.dev>
In-Reply-To: <447041@nixpkgs.nixlore.dev>
References: <447041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447041#issuecomment-3350386997
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unfortunate. It looks like the tooling lookup functions that check the host paths aren't actually used in a lot of cases, and many Qt packages hard-code QT_HOST_PATH instead, for example QtDeclarative below:

```cmake
# Set up QT_HOST_PATH as an extra root path to look for the ShaderToolsTools package
# when cross-compiling.
if(NOT "${QT_HOST_PATH}" STREQUAL "")
     set(_qt_backup_qtdeclarative_CMAKE_PREFIX_PATH ${CMAKE_PREFIX_PATH})
     set(_qt_backup_qtdeclarative_CMAKE_FIND_ROOT_PATH ${CMAKE_FIND_ROOT_PATH})
     list(PREPEND CMAKE_PREFIX_PATH "${QT_HOST_PATH_CMAKE_DIR}")
     list(PREPEND CMAKE_FIND_ROOT_PATH "${QT_HOST_PATH}")
endif()

# This can't use the find_package(Qt6 COMPONENTS) signature, because Qt6Config uses NO_DEFAULT and
# won't look at the prepend extra find root paths.
find_package(Qt6ShaderToolsTools ${PROJECT_VERSION} CONFIG
    PATHS
            ${_qt_additional_packages_prefix_path}
            ${_qt_additional_packages_prefix_path_env}
)

if(NOT "${QT_HOST_PATH}" STREQUAL "")
     set(CMAKE_PREFIX_PATH ${_qt_backup_qtdeclarative_CMAKE_PREFIX_PATH})
     set(CMAKE_FIND_ROOT_PATH ${_qt_backup_qtdeclarative_CMAKE_FIND_ROOT_PATH})
endif()
```

Now the main options I see are
1. Patch all the cmake files
2. Manually provide all tool paths via cmakeFlags
3. Create a symlink-join directory and populate QT_HOST_PATH, but I'm not aware of a way to do that from a hook.

Regardless of which option we pick here I think QT_ADDITIONAL_HOST_PACKAGES_PREFIX_PATH should still be populated for anything that *does* use Qt's tool lookup functions, because there are a few usages of those.

I'm going to ask if upstream has any recommendations.
