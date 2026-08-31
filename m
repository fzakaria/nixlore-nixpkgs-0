From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdrive: init at 4.0.4
Date: Mon, 31 Aug 2026 21:26:12 +0000
Message-ID: <536261.c5484834222@nixpkgs.nixlore.dev>
In-Reply-To: <536261@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261#issuecomment-5484834222
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nicolas-goudry 

I received a notification for the kDrive 3.8.6 release.

I built it locally removing the line 127 `mv $out/kDrive/sync-exclude.lst $out/bin` that is now integrated but there is also a need to correct the patch. Could you throw an eye on that from your side ?

Copilot suggests that but I'm not an expert :

```
modules/gui/kdrive-CMakeLists.txt.patch --- Text
 1 diff --git a/CMakeLists.txt b/CMakeLists.txt                                                             1 diff --git a/CMakeLists.txt b/CMakeLists.txt
 2 index 8f0ac5c47..e2fa70454 100644                                                                        .
 3 --- a/CMakeLists.txt                                                                                     2 --- a/CMakeLists.txt
 4 +++ b/CMakeLists.txt                                                                                     3 +++ b/CMakeLists.txt
 5 @@ -317,11 +317,13 @@ elseif(BUILD_CLIENT)                                                               4 @@ -327,3 +327,5 @@ elseif(BUILD_CLIENT)
 6          message(STATUS "CMAKE_SYSTEM_PROCESSOR=${CMAKE_SYSTEM_PROCESSOR}")                              .
 7          if(CMAKE_SYSTEM_PROCESSOR STREQUAL "x86_64")                                                    .
 8              find_program(CRASHPAD_HANDLER_PROGRAM NAMES crashpad_handler NO_CACHE)                      .
 9 -            message(STATUS "crashpad_handler found in ${CRASHPAD_HANDLER_PROGRAM}")                     5 -        message(STATUS "crashpad_handler found in ${CRASHPAD_HANDLER_PROGRAM}")
10 -            if(CMAKE_BUILD_TYPE STREQUAL "Debug")                                                       6 -        file(COPY ${CRASHPAD_HANDLER_PROGRAM} DESTINATION ${BIN_OUTPUT_DIRECTORY})
11 -                file(COPY ${CRASHPAD_HANDLER_PROGRAM} DESTINATION ${BIN_OUTPUT_DIRECTORY})              .
12 -            else()                                                                                      .
13 -                install(PROGRAMS ${CRASHPAD_HANDLER_PROGRAM} DESTINATION ${CMAKE_INSTALL_BINDIR})       7 -        install(PROGRAMS ${CRASHPAD_HANDLER_PROGRAM} DESTINATION ${CMAKE_INSTALL_BINDIR})
14 +            if(CRASHPAD_HANDLER_PROGRAM)                                                                8 +        if(CRASHPAD_HANDLER_PROGRAM)
15 +                message(STATUS "crashpad_handler found in ${CRASHPAD_HANDLER_PROGRAM}")                 9 +            message(STATUS "crashpad_handler found in ${CRASHPAD_HANDLER_PROGRAM}")
16 +                if(CMAKE_BUILD_TYPE STREQUAL "Debug")                                                  10 +            file(COPY ${CRASHPAD_HANDLER_PROGRAM} DESTINATION ${BIN_OUTPUT_DIRECTORY})
17 +                    file(COPY ${CRASHPAD_HANDLER_PROGRAM} DESTINATION ${BIN_OUTPUT_DIRECTORY})         ..
18 +                else()                                                                                 ..
19 +                    install(PROGRAMS ${CRASHPAD_HANDLER_PROGRAM} DESTINATION ${CMAKE_INSTALL_BINDIR})  11 +            install(PROGRAMS ${CRASHPAD_HANDLER_PROGRAM} DESTINATION ${CMAKE_INSTALL_BINDIR})
20 +                endif()                                                                                12 +        endif()
21              endif()
22          endif()
23      endif()
```
