From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: 4.0.2 -> 5.0.1
Date: Thu, 16 Apr 2026 21:36:46 +0000
Message-ID: <510112.rc3096504894@nixpkgs.nixlore.dev>
In-Reply-To: <510112.patch.7081881569af@nixpkgs.nixlore.dev>
References: <510112@nixpkgs.nixlore.dev> <510112.patch.7081881569af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510112#discussion_r3096504894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/use-dynamic-system-antlr4-runtime.patch b/pkgs/development/python-modules/afdko/use-dynamic-system-antlr4-runtime.patch
> @@ -1,53 +1,39 @@
> [...]
> +--- a/c/shared/CMakeLists.txt
> ++++ b/c/shared/CMakeLists.txt
> +@@ -125,7 +125,7 @@ add_library(shared OBJECT
> + target_include_directories(shared
> +     PRIVATE resource
> +     PUBLIC include ${CMAKE_BINARY_DIR}/c/shared)
> +-target_link_libraries(shared PUBLIC LibXml2::LibXml2)
> ++target_link_libraries(shared PUBLIC LibXml2::LibXml2 shared)

I think this change might cause those errors, at least they went away when I removed it:

```
 [31mCMake Error at c/shared/CMakeLists.txt:1 (add_library):

  Target "shared" links to itself.


[0m

[31mCMake Error at c/shared/CMakeLists.txt:1 (add_library):

  Target "shared" links to itself.


[0m

[31mCMake Error at c/shared/CMakeLists.txt:1 (add_library):

  Target "shared" links to itself.


[0m

[31mCMake Error at c/shared/CMakeLists.txt:1 (add_library):

  Target "shared" links to itself.


[0m

[31mCMake Error at c/shared/CMakeLists.txt:1 (add_library):

  Target "shared" links to itself. 
```
