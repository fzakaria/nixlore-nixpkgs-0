From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Mon, 27 Oct 2025 11:52:54 +0000
Message-ID: <445078.c3450893869@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#issuecomment-3450893869
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging a bit more, I found that debian has the headers. And that is because https://sources.debian.org/src/lib3mf/1.8.1%2Bds-6/CMakeLists.txt#L145

That `install(DIRECTORY Include/Common DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}")` was removed in v2: https://github.com/3MFConsortium/lib3mf/pull/178/files#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aL143

But installing directories Common & Model does no fix openscad support for lib3mf v2, because:
```
openscad-unstable> /build/source/src/io/export_3mf_v1.cc:37:10: fatal error: 'lib3mf/Model/COM/NMR_DLLInterfaces.h' file not found
openscad-unstable>    37 | #include <lib3mf/Model/COM/NMR_DLLInterfaces.h>
openscad-unstable>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
And that COM subdirectory was removed in v2, 6y ago: https://github.com/3MFConsortium/lib3mf/tree/v2.0.0-alpha/Include/Model

I guess more work is required to get openscad-unstable working with a lib3mf v2, and maybe that is out of the scope for this PR, because openscad-unstable is broken on master anyways.
