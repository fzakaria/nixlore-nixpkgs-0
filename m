From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: add `meta.pkgConfigModules`, split outputs
Date: Sun, 13 Sep 2026 04:09:30 +0000
Message-ID: <560607.c5651064890@nixpkgs.nixlore.dev>
In-Reply-To: <560607@nixpkgs.nixlore.dev>
References: <560607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560607#issuecomment-5651064890
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks `apache-orc` with this error:

```
apache-orc> CMake Error in c++/src/CMakeLists.txt:
apache-orc>   Imported target "orc_protobuf" includes non-existent path
apache-orc>
apache-orc>     "/build/source/PROTOBUF_INCLUDE_DIR-NOTFOUND"
apache-orc>
apache-orc>   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
apache-orc>
apache-orc>   * The path was deleted, renamed, or moved to another location.
apache-orc>
apache-orc>   * An install or uninstall procedure did not complete successfully.
apache-orc>
apache-orc>   * The installation package was faulty and references files it does not
apache-orc>   provide.
apache-orc>
apache-orc>
apache-orc>
apache-orc> -- Generating done (0.0s)
apache-orc> CMake Warning (unused-cli):
apache-orc>   Manually-specified variables were not used by the project:
apache-orc>
apache-orc>     BUILD_TESTING
apache-orc>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
apache-orc>     INSTALL_VENDORED_LIBS
apache-orc>     PROTOC_EXE
apache-orc>     Protobuf_PROTOC_EXE
apache-orc>     Protobuf_PROTOC_EXECUTABLE
apache-orc>
apache-orc>
apache-orc> CMake Generate step failed.  Build files cannot be regenerated correctly.
```

Found via git-bisect on staging, I'm not familiar with `apache-orc` or the way it consumes protobuf. Built via `nix-build . --attr apache-orc` on head of staging.
