From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix cmake files generation
Date: Thu, 08 Jan 2026 20:40:16 +0000
Message-ID: <477258.c3725698059@nixpkgs.nixlore.dev>
In-Reply-To: <477258@nixpkgs.nixlore.dev>
References: <477258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477258#issuecomment-3725698059
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you actually test this? I looked at the generated cmake files, and they still do not differentiate between multiple outputs for headers and binary libraries.

What do you mean? When I build it I see:
```cmake
set(OPENSSL_LIBRARY_DIR "${_ossl_prefix}/lib")
set(OPENSSL_INCLUDE_DIR "${_ossl_prefix}/../gz0bnj84p0vv8njnb624yhdwqq0ay2bd-openssl-3.6.0-dev/include")
```
so they seem to be differentiated.

> Do you have a publicly available package, where you want to use cmake, that I can test against?

`remmina` uses `find_package(OpenSSL)` in its main `CMakeLists.txt`: https://gitlab.com/Remmina/Remmina/-/blob/9b586bfd343dbd6cad848d87bef8ee2dcb2975dc/CMakeLists.txt#L484
