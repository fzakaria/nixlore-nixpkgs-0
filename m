From: "bear-dev" <bear-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: 2.4.2 -> 2.5.3
Date: Tue, 17 Nov 2026 04:12:36 +0000
Message-ID: <588520.c6938062230@nixpkgs.nixlore.dev>
In-Reply-To: <588520@nixpkgs.nixlore.dev>
References: <588520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588520#issuecomment-6938062230
X-GitHub-Login: bear-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a small xwWidgets fix to @haylinmoore OrcaSlicer 2.4.2 -> 2.5.0 update (https://github.com/haylinmoore/nixpkgs/pull/1). I've succesfully tested 2.5.0 build, and it works without any issues.

The 2.5.0 -> 2.5.1 update is pretty straitforward. With expat updated to 2.10, explicitly point CMake to its headers and library by adding these entries to the existing cmakeFlags:
```
    cmakeFlags = [
      # ...
      (lib.cmakeOptionType "PATH" "EXPAT_INCLUDE_DIR" "${lib.getDev expat}/include")
      (lib.cmakeOptionType "FILEPATH" "EXPAT_LIBRARY" "${lib.getLib expat}/lib/libexpat.so")
      # ...
    ];
```
https://github.com/user-attachments/assets/1fbcbfb8-f8aa-43b0-9c24-f8ddf78f5e19
