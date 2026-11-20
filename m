From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 20 Nov 2026 13:51:30 +0000
Message-ID: <583190.rc4643238205@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.bb77654cdb91@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.bb77654cdb91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4643238205
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yoga/package.nix b/pkgs/by-name/yo/yoga/package.nix

```suggestion
  postPatch = ''
    # enable_testing() must be in top level
    # ref. https://github.com/react/yoga/pull/2096
    substituteInPlace CMakeLists.txt --replace-fail \
      "add_subdirectory(tests)" \
      "enable_testing()
      add_subdirectory(tests)" \

    # use system gtest
    # ref. https://github.com/react/yoga/pull/2064
    substituteInPlace tests/CMakeLists.txt --replace-fail \
      "FetchContent_MakeAvailable(googletest)" \
      "find_package(GTest CONFIG REQUIRED)"
  '';

  nativeBuildInputs = [ cmake ];
  checkInputs = [ gtest ];

  cmakeFlags = [
    "-DCMAKE_CXX_FLAGS=-Wno-error=array-bounds"
  ];

  doCheck = true;
```
